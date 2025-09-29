package net.bigpoint.cityrama.model.sound
{
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class StaticSoundDelegate
   {
      public static const BUTTON_CLICK:String = "BTNCLICK";
      
      public static const OPEN_POPUP:String = "OPEN_POPUP";
      
      public static const DEXTRO_SPEND:String = "DEXTRO_SPEND";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         BUTTON_CLICK = "BTNCLICK";
         if(_loc1_ || _loc2_)
         {
            OPEN_POPUP = "OPEN_POPUP";
            if(_loc2_)
            {
            }
         }
         §§goto(addr50);
      }
      
      public static const RC_SPEND:String = "RC_SPEND";
      
      if(_loc1_ || StaticSoundDelegate)
      {
         DEXTRO_SPEND = "DEXTRO_SPEND";
      }
      addr50:
      
      public function StaticSoundDelegate()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function playSound(param1:String) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SoundProxy = Facade.getInstance().retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc3_:* = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§push(BUTTON_CLICK);
            if(_loc4_ || Boolean(_loc3_))
            {
               §§push(_loc3_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(_loc5_)
                        {
                           addr93:
                        }
                     }
                  }
                  else
                  {
                     §§push(OPEN_POPUP);
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        §§push(_loc3_);
                        if(_loc4_)
                        {
                        }
                        addr105:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr135);
                        }
                        else
                        {
                           §§push(DEXTRO_SPEND);
                        }
                     }
                     addr97:
                     §§push(_loc3_);
                     if(_loc4_ || StaticSoundDelegate)
                     {
                        §§goto(addr105);
                     }
                     if(§§pop() !== §§pop())
                     {
                        §§push(4);
                     }
                  }
                  §§goto(addr135);
                  if(_loc4_)
                  {
                     addr130:
                  }
                  §§goto(addr135);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§push(1);
                     if(!(_loc5_ && StaticSoundDelegate))
                     {
                        §§goto(addr93);
                     }
                  }
                  §§goto(addr135);
               }
               else
               {
                  §§push(RC_SPEND);
                  if(!_loc5_)
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr127);
            }
            §§goto(addr97);
            §§push(_loc3_);
         }
         §§push(2);
         if(_loc5_)
         {
            §§goto(addr130);
         }
         addr135:
         switch(§§pop())
         {
            case 0:
            case 1:
               _loc2_.playButtonClick();
               if(!_loc5_)
               {
                  break;
               }
               addr34:
               break;
            case 2:
            case 3:
               _loc2_.playRCSpend();
               if(_loc4_)
               {
                  §§goto(addr34);
               }
         }
         _loc2_ = null;
      }
   }
}

