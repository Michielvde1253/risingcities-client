package net.bigpoint.cityrama.view.cursor
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.FieldCursorProxy;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CursorMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "CursorMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "CursorMediator";
      }
      
      private var _fieldCursorProxy:FieldCursorProxy;
      
      private var _applicationModeProxy:ApplicationModeProxy;
      
      public function CursorMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(!(_loc4_ && Boolean(param1)))
            {
               this._fieldCursorProxy = FieldCursorProxy(facade.retrieveProxy(FieldCursorProxy.NAME));
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
         }
         this._applicationModeProxy = ApplicationModeProxy(facade.retrieveProxy(ApplicationModeProxy.NAME));
         addr63:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR,ApplicationNotificationConstants.APPLICATION_CURSOR_INIT,ApplicationNotificationConstants.DETACH_GFX_FROM_CURSOR,ApplicationNotificationConstants.ATTACH_GFX_TO_CURSOR];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_)
         {
            §§push(ApplicationNotificationConstants.DETACH_GFX_FROM_CURSOR);
            if(_loc3_ || Boolean(this))
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                        addr160:
                        §§push(1);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.APPLICATION_CHANGE_CURSOR);
                     if(_loc3_)
                     {
                     }
                     addr197:
                     §§push(_loc2_);
                  }
                  §§goto(addr212);
               }
               §§goto(addr198);
            }
            §§push(_loc2_);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr160);
                  }
                  else
                  {
                     addr191:
                     §§push(2);
                     if(!_loc3_)
                     {
                        §§goto(addr207);
                     }
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.ATTACH_GFX_TO_CURSOR);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                     }
                     addr198:
                     if(§§pop() === §§pop())
                     {
                        addr199:
                        §§push(3);
                        if(!(_loc4_ && _loc3_))
                        {
                           addr207:
                        }
                     }
                     else
                     {
                        §§push(4);
                     }
                     §§goto(addr212);
                  }
                  §§goto(addr197);
               }
               §§goto(addr212);
            }
            if(§§pop() === §§pop())
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr191);
               }
               §§goto(addr212);
            }
            else
            {
               §§goto(addr197);
               §§push(ApplicationNotificationConstants.APPLICATION_CURSOR_INIT);
            }
            §§goto(addr199);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr212:
         switch(§§pop())
         {
            case 0:
            case 1:
               §§push(param1.getBody() is String);
               if(_loc3_ || Boolean(_loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(!_loc4_)
                        {
                           §§push(param1.getBody() == "");
                           if(_loc3_)
                           {
                           }
                        }
                        addr69:
                        break;
                     }
                     §§push(!§§pop());
                  }
               }
               if(!§§pop())
               {
                  this.setCursorByMode(this._applicationModeProxy.mode);
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  break;
               }
               if(!_loc4_)
               {
                  this.setCursorByMode(param1.getBody() as String);
                  if(_loc3_ || _loc3_)
                  {
                  }
                  break;
               }
               §§goto(addr69);
            case 2:
               §§push(this._fieldCursorProxy);
               if(!(_loc4_ && _loc3_))
               {
                  §§push(FieldCursorProxy.CURSOR_ATTACHED_ITEM);
                  if(!_loc4_)
                  {
                     §§pop().invokeCursor(§§pop());
                     if(_loc3_ || Boolean(param1))
                     {
                        break;
                     }
                  }
                  addr113:
                  break;
               }
               addr96:
               §§push(FieldCursorProxy.CURSOR_NORMAL);
               §§pop().invokeCursor(§§pop());
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr113);
               }
               break;
            case 3:
               §§goto(addr96);
               §§push(this._fieldCursorProxy);
         }
      }
      
      private function setCursorByMode(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(_loc3_)
         {
            §§push(FieldCursorProxy.CURSOR_RESET);
            if(_loc3_ || Boolean(this))
            {
               §§push(_loc2_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                           addr199:
                        }
                     }
                     §§goto(addr306);
                  }
                  else
                  {
                     §§push(ApplicationModeProxy.MODE_NORMAL);
                     if(!_loc4_)
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§push(1);
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§goto(addr199);
                                 }
                              }
                              else
                              {
                                 addr249:
                                 §§push(3);
                                 if(!(_loc3_ || _loc3_))
                                 {
                                    addr301:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationModeProxy.MODE_DESTROY);
                              if(_loc4_ && Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr306);
                        }
                        addr246:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr249);
                           }
                           §§goto(addr306);
                        }
                        else
                        {
                           §§push(ApplicationModeProxy.MODE_BUILD);
                           if(_loc3_)
                           {
                              §§push(_loc2_);
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 addr270:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§push(4);
                                       if(_loc4_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    §§goto(addr306);
                                 }
                                 else
                                 {
                                    §§push(ApplicationModeProxy.MODE_IMPROVEMENT);
                                 }
                              }
                              §§goto(addr292);
                           }
                        }
                     }
                     addr291:
                     addr292:
                     if(§§pop() !== §§pop())
                     {
                        §§push(6);
                     }
                     addr306:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(this._fieldCursorProxy);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§pop().resetCursor();
                              if(_loc3_ || Boolean(param1))
                              {
                                 break;
                              }
                              addr78:
                              break;
                           }
                           addr112:
                           §§push(FieldCursorProxy.CURSOR_NORMAL);
                           if(!_loc3_)
                           {
                              addr125:
                              §§pop().invokeCursor(§§pop());
                              if(_loc4_ && Boolean(param1))
                              {
                              }
                              break;
                           }
                           addr116:
                           §§pop().invokeCursor(§§pop());
                           if(_loc3_)
                           {
                              addr119:
                           }
                           break;
                        case 1:
                           §§push(this._fieldCursorProxy);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§push(FieldCursorProxy.CURSOR_NORMAL);
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§pop().invokeCursor(§§pop());
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                              }
                              else
                              {
                                 addr93:
                                 §§pop().invokeCursor(§§pop());
                                 if(_loc3_ || Boolean(this))
                                 {
                                    addr101:
                                    break;
                                 }
                              }
                           }
                           else
                           {
                              §§goto(addr112);
                           }
                           §§goto(addr119);
                        case 2:
                           §§push(this._fieldCursorProxy);
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              §§push(FieldCursorProxy.CURSOR_DEMOLISH);
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 §§pop().invokeCursor(§§pop());
                                 if(!_loc4_)
                                 {
                                    §§goto(addr78);
                                 }
                                 else
                                 {
                                    §§goto(addr101);
                                 }
                              }
                           }
                           else
                           {
                              addr89:
                              §§push(FieldCursorProxy.CURSOR_MOVE);
                              if(_loc3_)
                              {
                                 §§goto(addr93);
                              }
                              §§goto(addr119);
                           }
                           §§goto(addr116);
                        case 3:
                           §§push(this._fieldCursorProxy);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§goto(addr89);
                           }
                           else
                           {
                              §§goto(addr112);
                           }
                        case 4:
                           §§push(this._fieldCursorProxy);
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr112);
                           }
                           else
                           {
                              addr123:
                              §§push(FieldCursorProxy.CURSOR_IMPROVEMENT);
                           }
                           §§goto(addr125);
                        case 5:
                           §§goto(addr123);
                           §§push(this._fieldCursorProxy);
                     }
                     return;
                     §§push(_loc2_);
                  }
                  §§push(5);
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr301);
                  }
                  §§goto(addr306);
               }
               addr217:
               if(§§pop() === §§pop())
               {
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     §§goto(addr249);
                  }
                  §§goto(addr301);
               }
               else
               {
                  §§push(ApplicationModeProxy.MODE_MOVE);
                  if(!_loc4_)
                  {
                     §§push(_loc2_);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§goto(addr246);
                     }
                     §§goto(addr292);
                  }
                  §§goto(addr291);
               }
            }
            §§push(_loc2_);
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr217);
            }
            §§goto(addr270);
         }
         §§push(2);
         if(!(_loc3_ || Boolean(_loc2_)))
         {
            §§goto(addr301);
         }
         §§goto(addr306);
      }
   }
}

