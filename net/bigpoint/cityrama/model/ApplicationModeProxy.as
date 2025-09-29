package net.bigpoint.cityrama.model
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.menu.MenuNavigationConstants;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ApplicationModeProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ApplicationModeProxy";
      
      public static const MODE_BUILD:String = "MODE_BUILD";
      
      public static const MODE_DESTROY:String = "MODE_DESTROY";
      
      public static const MODE_MOVE:String = "MODE_MOVE";
      
      public static const MODE_IMPROVEMENT:String = "MODE_IMPROVEMENT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "ApplicationModeProxy";
         if(_loc1_)
         {
         }
         addr55:
         MODE_MOVE = "MODE_MOVE";
         if(_loc2_ || _loc2_)
         {
            addr65:
            MODE_IMPROVEMENT = "MODE_IMPROVEMENT";
         }
         §§goto(addr68);
      }
      
      public static const MODE_NORMAL:String = "MODE_NORMAL";
      
      if(!_loc1_)
      {
         MODE_BUILD = "MODE_BUILD";
         if(_loc2_)
         {
            MODE_DESTROY = "MODE_DESTROY";
            if(_loc1_)
            {
            }
            §§goto(addr65);
         }
         addr68:
         return;
      }
      §§goto(addr55);
      
      private var _mode:String;
      
      private var _oldMode:String;
      
      public function ApplicationModeProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      public function get mode() : String
      {
         return this._mode;
      }
      
      public function set mode(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(param1 == this._mode)
            {
               if(!_loc4_)
               {
                  return;
               }
               §§goto(addr45);
            }
            else
            {
               this._oldMode = this._mode;
               if(_loc3_ || Boolean(this))
               {
                  addr45:
                  this._mode = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  §§goto(addr93);
               }
            }
         }
         §§push(§§findproperty(sendNotification));
         §§push("APPLICATION_");
         if(!(_loc4_ && _loc3_))
         {
            §§push(§§pop() + this._oldMode);
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr86);
            }
         }
         addr86:
         §§push("_DEINITIALIZE");
         if(!_loc4_)
         {
            §§push(§§pop() + §§pop());
         }
         §§pop().sendNotification(§§pop(),{
            (§§pop()):this._oldMode,
            "newMode":this._mode
         });
         addr93:
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(_loc3_ || Boolean(_loc2_))
         {
            _loc2_.reset();
            if(!_loc4_)
            {
               §§push(§§findproperty(sendNotification));
               §§push("APPLICATION_");
               if(_loc3_)
               {
                  §§push(§§pop() + this._mode);
                  if(!_loc4_)
                  {
                     addr138:
                     §§push("_INITIALIZE");
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().sendNotification(§§pop(),{
                        (§§pop()):this._oldMode,
                        "newMode":this._mode
                     });
                     if(_loc3_)
                     {
                        sendNotification(ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR,this._mode);
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr138);
               §§push("oldMode");
            }
            sendNotification(ApplicationNotificationConstants.APPLICATION_MODE_NEW);
         }
         "oldMode";
      }
      
      public function setSubNavigation(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(MenuNavigationConstants.SUB_CURSOR_NORMAL);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               addr117:
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr126);
                  }
                  else
                  {
                     §§push(MenuNavigationConstants.SUB_CURSOR_MOVE);
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                     addr116:
                     §§push(_loc2_);
                  }
               }
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               §§goto(addr126);
            }
            §§push(_loc2_);
            if(_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(1);
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr126);
               }
               else
               {
                  §§goto(addr116);
                  §§push(MenuNavigationConstants.SUB_CURSOR_DESTROY);
               }
            }
            §§goto(addr117);
         }
         §§push(2);
         if(_loc3_)
         {
         }
         addr126:
         switch(§§pop())
         {
            case 0:
               this.mode = MODE_NORMAL;
               if(_loc4_)
               {
                  break;
               }
               addr40:
               break;
            case 1:
               this.mode = MODE_MOVE;
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  break;
               }
               §§goto(addr40);
               break;
            case 2:
               this.mode = MODE_DESTROY;
               if(_loc4_)
               {
                  §§goto(addr40);
               }
         }
      }
      
      public function get oldMode() : String
      {
         return this._oldMode;
      }
   }
}

