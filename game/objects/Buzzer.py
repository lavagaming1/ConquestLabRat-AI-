
from engine.sprites import ObjAnimator # calls animatesprites 
from game.objbase import GameObject    #
from game.objects import register


@register(0x62)                                  # a free id (it is ObjNull in your Sprite_ListingK too)
class Buzzer(GameObject):
    name = "Buzzer"                              # shown in the F4 labels and in the inspector

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        
        self.sheet = world.assets.sheet("objects/Buzzer")
        self.anim = ObjAnimator(world.assets.animations("objects/Buzzer_anims"), "idle")
        

        self.priority = 0x200                    
        self.code = self.run                     
        self.anim.step()                        
        self.frame = self.anim.frame            
        self.x_vel = -0x100 
        self.Obj4B_move_timer = 0x100 
        self.routine = 0x0
        self.rotation = 0x0 
        self.collision_flags = 0xA           
        self.RotateCount = 0x0   
        self.Obj4B_turn_delay = 0x0 
        self.Obj4B_shooting_flag = 0x0  
        self.Obj4B_shot_timer = 0x00 # shot timer 
        self.routine_secondary = 0x0 # set to roaming routine  
        self.Flame = Obj4B_Flame(self.world, self)
        self.world.objects.add(self.Flame) 
        if self.render_flags & 1:
           self.x_vel = -self.x_vel        
       
      
#----------------------------------------------------------------------------------------------------------
    def run(self):
             
        
        if   self.routine_secondary == 0:
             self.Obj4B_Roaming()   
             return              
        else: 
             self.Obj4B_Shooting() 
             return                    # go away when Sonic is far off; comes back with him
    def Obj4B_Roaming(self):
           self.Obj4B_ChkPlayers()  #jsr to it 
           self.Obj4B_turn_delay -= 0x1 
           if  self.Obj4B_turn_delay == 0xF: #turn around 
               self.Obj4B_shooting_flag = 0x10 #turn around 
               self.x_vel = -self.x_vel
               self.render_flags ^= 1
               self.Obj4B_move_timer = 0x100 #resets timer 
           elif  self.Obj4B_turn_delay > 0: 
                 return   
           else:    
               self.Obj4B_move_timer -=0x1 
           if  self.Obj4B_move_timer > 0: 
               self.O4bChkScreen() 
               self.move()  # if its not negative then move if it is then dont
               self.anim.step()                         # one tick of the animation
               self.frame = self.anim.frame             # GameObject.draw() draws self.frame from self.sheet
           else:
               self.Obj4B_turn_delay = 0x1E   
               return                
    def Obj4B_ChkPlayers(self):
        if self.Obj4B_shooting_flag == 0:  #bne if it equals something 
             return   # do nothing if shotting flag is on 
        else: 
             self.sonic = self.world.sonic.x
             self.sonic_xpos = self.sonic
             self.x_distance = self.sonic_xpos - self.x
        if self.x_distance < 0: 
           self.x_distance = - self.x_distance # neg.w 
        else:   
             if self.x_distance < 0x28 or self.x_distance > 0x30:
                return   
             else: 
                 
                 # if self.x_distance > 0: # is this positive ? 
                                 # Obj4B_PlayerIsLeft # idk ho to do this check specifically   
       
                 #    else:                         
                                 
                              self.Obj4B_shooting_flag = 0x0   # disable shooting flag 
                              self.Obj4B_shot_timer = 0x32 # shot timer 
                              self.routine_secondary = 0x2 # set shotting routine 
                              self.sheet = self.world.assets.sheet("objects/Buzzer")
                              self.anim = ObjAnimator(self.world.assets.animations("objects/Buzzer_anims"), "Shooter")

            
    def Obj4B_Shooting(self): 
        self.Obj4B_shot_timer -= 0x1 
        if  self.Obj4B_shot_timer < 0:
            self.routine_secondary = 0x0 # reset back to hovering 
            self.sheet = self.world.assets.sheet("objects/Buzzer")
            self.anim = ObjAnimator(self.world.assets.animations("objects/Buzzer_anims"), "idle")
        elif  self.Obj4B_shot_timer == 0x14:
              
              
              self.projectile = Obj4B_Projectile(self.world, self)
              self.world.objects.add(self.projectile) 
        else:               
            # its shooting time             
              return   
        # a copy of a subroutine that removes object and its child     

                  
                               
#-------------------------------------------------------------------------------------------------------------------------------
# Buzzer's mistle 
#-------------------------------------------------------------------------------------------------------------------------------              
class Obj4B_Projectile(GameObject):
    
    name = "Obj4B_Projectile"

    def __init__(self, world, Buzzer):
        GameObject.__init__(self, world,Buzzer.x,Buzzer.y + 0x18)
        self.Buzzer = Buzzer # this is how you call a link ? 
        self.priority = 0x100
        self.width = self.height = 0x14
        self.code = self.ProjectileGo                           
        self.sheet = self.world.assets.sheet("objects/Buzzer")
        self.anim = ObjAnimator(self.world.assets.animations("objects/Buzzer_anims"), "Misstle")  
        self.collision_flags = 0x98 # SET COLLISION yeah im mad ! 
        self.render_flags = Buzzer.render_flags # self.world.self.Buzzer # ig this is how you call the object ? 
        self.x = Buzzer.x    
        if self.render_flags & 1:
           self.x -= 0xD 
        else:
             self.x += 0xD 
             return          
    def ProjectileGo(self):
        self.move() 
        self.CheckBounds()
        self.anim.step()                         # one tick of the animation
        self.frame = self.anim.frame             # GameObject.draw() draws self.frame from self.sheet 
        self.y_vel = 0x180  
        if self.render_flags & 1:
           self.x_vel = 0x180  
            
        else:             
             self.x_vel = -0x180     
             
        return   
    def CheckBounds(self):
        
        self.RangeY =  self.world.sonic.y - self.y   # get our range 
        if  self.RangeY + 0xE0 < 0: 
                        
            return self.delete() 
#-------------------------------------------------------------------------------------------------------------
# small flame that follows buzzer :v 
#-------------------------------------------------------------------------------------------------------------           
class Obj4B_Flame(GameObject):
    
    name = "Obj4B_Flame"

    def __init__(self, world, Buzzer):
        GameObject.__init__(self, world,Buzzer.x,Buzzer.y)
        self.Buzzer = Buzzer # this is how you call a link ? 
        self.priority = 0x100
        self.width = self.height = 0x14
        self.code = self.FlameFollow    # move.l # follow                        
        self.sheet = self.world.assets.sheet("objects/Buzzer")
        self.anim = ObjAnimator(self.world.assets.animations("objects/Buzzer_anims"), "SmallFire")  
        self.adjusted_dx = 0x3 
        self.adjusted_dy = 0x1   
        return          
    def FlameFollow(self):
        self.move() 
        self.anim.step()                         # one tick of the animation
        self.frame = self.anim.frame             # GameObject.draw() draws self.frame from self.sheet
        self.render_flags = self.Buzzer.render_flags         
        if self.render_flags & 1:  
           self.x = self.Buzzer.x - self.adjusted_dx
           self.y = self.Buzzer.y + self.adjusted_dx
        else: 
            # <------ this direction  
           self.x = self.Buzzer.x + self.adjusted_dx
           self.y = self.Buzzer.y + self.adjusted_dx      
            
        if self.Buzzer.status & 0x80: # is this buzzer dead ? if so then yeah ! remove this item ( aka flame)
           self.delete()             
        return   

             
        

          
           
           
           
         
        
        
        