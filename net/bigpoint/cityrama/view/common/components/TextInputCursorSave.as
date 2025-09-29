package net.bigpoint.cityrama.view.common.components
{
   import flash.display.DisplayObject;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.ApplicationFacade;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.init.SystemManager;
   import net.bigpoint.cityrama.model.field.FieldCursorProxy;
   import spark.components.TextInput;
   
   public class TextInputCursorSave extends TextInput
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         _skinParts = {
            "textDisplay":false,
            "promptDisplay":false
         };
      }
      
      private var _focusedIn:Boolean = false;
      
      private var _listenerAdded:Boolean = false;
      
      public function TextInputCursorSave()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function initializationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initializationComplete();
            if(_loc2_ || _loc2_)
            {
               if(!stage)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               else if(!this._listenerAdded)
               {
                  if(!_loc1_)
                  {
                     SystemManager.rawStage.stage.addEventListener(MouseEvent.MOUSE_DOWN,this.system_mouseDownHandler,false,0,true);
                     if(_loc2_)
                     {
                     }
                     addr90:
                     this._listenerAdded = true;
                     if(_loc1_)
                     {
                     }
                  }
                  this._focusedIn = false;
               }
            }
            §§goto(addr98);
         }
         this.addEventListener(MouseEvent.MOUSE_OUT,this.bruteForceReset,false,0,true);
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr90);
         }
         addr98:
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            super.removeEventListener(param1,param2,param3);
         }
      }
      
      private function bruteForceReset(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ApplicationFacade.getInstance().sendNotification(ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR,FieldCursorProxy.CURSOR_RESET);
         }
      }
      
      private function system_mouseDownHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(!param1.target);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() == this);
               if(_loc3_ || Boolean(this))
               {
               }
               addr88:
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§push(this._focusedIn);
                     if(!_loc2_)
                     {
                        §§push(§§pop());
                        if(!(_loc2_ && _loc2_))
                        {
                           addr108:
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc3_))
                              {
                                 addr117:
                                 §§pop();
                                 addr165:
                                 if(!_loc2_)
                                 {
                                    §§push(Boolean(stage));
                                 }
                                 this._focusedIn = false;
                              }
                           }
                        }
                     }
                     addr122:
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  if(stage)
                  {
                     if(_loc3_)
                     {
                        addr134:
                        stage.focus = null;
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr165);
                     }
                  }
                  ApplicationFacade.getInstance().sendNotification(ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR,FieldCursorProxy.CURSOR_RESET);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr165);
                  }
               }
            }
            §§push(!§§pop());
            if(_loc3_ || _loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§push(!this.contains(param1.target as DisplayObject));
                           if(_loc2_ && Boolean(param1))
                           {
                           }
                           §§goto(addr117);
                        }
                        §§goto(addr134);
                     }
                     §§goto(addr108);
                  }
                  §§goto(addr88);
               }
               §§goto(addr108);
            }
            §§goto(addr122);
         }
      }
      
      override protected function focusInHandler(param1:FocusEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.focusInHandler(param1);
            if(!(_loc2_ && _loc3_))
            {
               this._focusedIn = true;
            }
         }
      }
      
      override protected function focusOutHandler(param1:FocusEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.focusOutHandler(param1);
         }
      }
   }
}

