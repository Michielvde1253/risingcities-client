package net.bigpoint.cityrama.view.assistants
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.assistants.AssistViewProxy;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolViewVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.assistants.ui.components.PatrolInfoComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.PatrolSideMenu;
   import net.bigpoint.cityrama.view.miniLayer.PatrolMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.PatrolMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PatrolSideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "PatrolSideMenuMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "PatrolSideMenuMediator";
      }
      
      private var _assiViewProxy:AssistViewProxy;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _data:PatrolViewVo;
      
      public function PatrolSideMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_ || _loc1_)
            {
               this._assiViewProxy = facade.retrieveProxy(AssistViewProxy.NAME) as AssistViewProxy;
               if(_loc1_)
               {
               }
               §§goto(addr83);
            }
            this._data = this._assiViewProxy.getPatrolViewVo();
            §§goto(addr52);
         }
         this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(!_loc1_)
         {
            addr52:
            if(!(_loc1_ && _loc2_))
            {
               this.component.data = this._data;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr83);
         }
         addr83:
         this.setupListener();
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               §§push(PatrolSideMenu.CLICK_INFO);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.onClick);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr87);
               }
               §§goto(addr70);
            }
            addr54:
            §§push(PatrolSideMenu.HIDE_INFO);
            if(_loc1_ || _loc2_)
            {
               addr70:
               §§pop().addEventListener(§§pop(),this.onMouseOut);
               if(!(_loc2_ && _loc1_))
               {
                  addr84:
                  this.component.addEventListener(PatrolSideMenu.SHOW_INFO,this.onMouseOver);
               }
               addr87:
               return;
            }
            §§goto(addr84);
         }
         §§push(this.component);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr54);
         }
         §§goto(addr84);
      }
      
      private function onClick(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PopupSettingsVo = null;
         if(!_loc3_)
         {
            if(!this._data.isActive)
            {
               if(_loc4_)
               {
               }
               addr29:
               _loc2_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
               if(_loc4_)
               {
                  _loc2_.modal = true;
                  if(_loc4_ || Boolean(param1))
                  {
                     _loc2_.viewClass = PatrolMiniLayer;
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr99:
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
                  }
               }
               _loc2_.mediatorClass = PatrolMiniLayerMediator;
               if(_loc4_ || _loc3_)
               {
                  _loc2_.mediatorName = PatrolMiniLayerMediator.NAME;
                  if(!_loc3_)
                  {
                     _loc2_.data = this._assiViewProxy.getPatrolOptions();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr99);
                     }
                  }
               }
            }
            return;
         }
         this.component.menuContainer.removeAllElements();
         §§goto(addr29);
      }
      
      private function onMouseOut(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.component.menuContainer.removeAllElements();
         }
      }
      
      private function onMouseOver(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PatrolInfoComponent = new PatrolInfoComponent();
         if(!(_loc3_ && Boolean(param1)))
         {
            _loc2_.data = this._assiViewProxy.getPatrolViewVo();
            if(_loc4_)
            {
            }
            §§goto(addr44);
         }
         this.component.menuContainer.addElement(_loc2_);
         addr44:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.ASSIST_DATA_CHANGE,ApplicationNotificationConstants.TIMESTAMP_SET,ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_)
         {
            §§push(ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr256:
                        §§push(2);
                        if(!_loc3_)
                        {
                           addr267:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.ASSIST_DATA_CHANGE);
                     if(_loc3_)
                     {
                     }
                     addr238:
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr256);
                           }
                        }
                        else
                        {
                           addr262:
                           §§push(ApplicationNotificationConstants.SHOW_GUI);
                           §§push(_loc2_);
                        }
                     }
                     if(§§pop() !== §§pop())
                     {
                        §§push(4);
                     }
                  }
                  §§goto(addr272);
               }
               §§goto(addr217);
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               addr217:
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(1);
                     if(_loc4_)
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr256);
                  }
                  §§goto(addr267);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.TIMESTAMP_SET);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr238);
                  }
                  §§goto(addr262);
               }
            }
            §§goto(addr238);
         }
         §§push(3);
         if(_loc3_)
         {
            §§goto(addr267);
         }
         addr272:
         switch(§§pop())
         {
            case 0:
               §§push(this.component);
               if(!_loc4_)
               {
                  addr168:
                  §§push(this.component);
                  if(!_loc4_)
                  {
                     §§push(this._playfieldObjectsProxy);
                     if(_loc3_)
                     {
                        §§push(§§pop().infrastructureBuildingList.length > 0);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(§§pop());
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              _loc2_ = §§pop();
                              if(!_loc4_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(_loc2_);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       if(_loc3_)
                                       {
                                          §§pop().visible = §§pop();
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          addr182:
                                          §§push(this.component);
                                          if(!(_loc3_ || Boolean(param1)))
                                          {
                                             addr166:
                                             §§push(this.component);
                                          }
                                          break;
                                       }
                                       addr174:
                                       §§pop().visible = §§pop();
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§goto(addr182);
                                       }
                                       break;
                                    }
                                    addr173:
                                    §§goto(addr174);
                                 }
                                 addr172:
                                 §§goto(addr173);
                                 §§push(_loc2_);
                              }
                           }
                           else
                           {
                              addr138:
                              _loc2_ = §§pop();
                              if(!_loc4_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(_loc2_);
                                    if(_loc3_)
                                    {
                                       if(_loc3_)
                                       {
                                          §§pop().visible = §§pop();
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             addr163:
                                          }
                                          break;
                                       }
                                       §§goto(addr182);
                                    }
                                    §§goto(addr174);
                                 }
                                 §§goto(addr173);
                              }
                              §§goto(addr172);
                           }
                           addr171:
                           §§pop().includeInLayout = §§pop();
                           §§goto(addr172);
                        }
                        else
                        {
                           addr135:
                           §§push(§§pop());
                           if(_loc3_)
                           {
                              §§goto(addr138);
                           }
                           §§goto(addr171);
                        }
                        §§goto(addr171);
                     }
                     else
                     {
                        addr117:
                        §§push(§§pop().infrastructureBuildingList.length > 0);
                        if(_loc3_ || Boolean(param1))
                        {
                           §§goto(addr135);
                        }
                        §§goto(addr170);
                     }
                     §§push(§§pop());
                  }
                  §§goto(addr169);
                  §§push(false);
               }
               §§pop().data = this._data;
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  break;
               }
               §§goto(addr163);
               break;
            case 1:
            case 2:
               this._data = this._assiViewProxy.getPatrolViewVo();
               if(!_loc4_)
               {
                  §§goto(addr182);
               }
               §§goto(addr163);
            case 3:
               if(param1.getBody() == true)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(this.component);
                     if(_loc3_)
                     {
                        §§push(this.component);
                        if(!_loc4_)
                        {
                           §§goto(addr117);
                           §§push(this._playfieldObjectsProxy);
                        }
                        §§goto(addr169);
                     }
                     §§goto(addr168);
                  }
                  break;
               }
               §§push(this.component);
               §§goto(addr166);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRemove();
            if(!_loc1_)
            {
               §§push(this.component);
               if(_loc2_ || _loc2_)
               {
                  §§push(PatrolSideMenu.CLICK_INFO);
                  if(!(_loc1_ && _loc2_))
                  {
                     §§pop().removeEventListener(§§pop(),this.onClick);
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this.component);
                        if(_loc2_)
                        {
                        }
                        addr94:
                        §§pop().removeEventListener(PatrolSideMenu.SHOW_INFO,this.onMouseOver);
                     }
                  }
                  addr80:
                  §§pop().removeEventListener(§§pop(),this.onMouseOut);
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§push(PatrolSideMenu.HIDE_INFO);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr80);
               }
               §§goto(addr94);
            }
            return;
         }
         §§goto(addr94);
         §§push(this.component);
      }
      
      public function get component() : PatrolSideMenu
      {
         return super.viewComponent as PatrolSideMenu;
      }
   }
}

