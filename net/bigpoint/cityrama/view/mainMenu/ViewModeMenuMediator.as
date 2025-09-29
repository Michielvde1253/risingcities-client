package net.bigpoint.cityrama.view.mainMenu
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.ViewmodeGroupComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ViewModeMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ViewModeMenuMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "ViewModeMenuMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      private var _cookieProxy:LocalStorageProxy;
      
      public function ViewModeMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.onRegister();
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr53);
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         if(_loc1_)
         {
            addr53:
            this._cookieProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
            if(!(_loc2_ && _loc2_))
            {
               addr68:
               this.setupListeners();
            }
            return;
         }
         §§goto(addr68);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.onRemove();
            if(_loc1_)
            {
            }
            §§goto(addr26);
         }
         this.removeListeners();
         addr26:
      }
      
      override public function getMediatorName() : String
      {
         return ViewModeMenuMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      public function get component() : ViewmodeGroupComponent
      {
         return super.viewComponent as ViewmodeGroupComponent;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§push(ViewmodeGroupComponent.EVENT_FIRE_SELECTED);
               if(_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.heatmapSelectionChanged);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.component);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(ViewmodeGroupComponent.EVENT_HOSPITAL_SELECTED);
                        if(_loc2_)
                        {
                           §§pop().addEventListener(§§pop(),this.heatmapSelectionChanged);
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
                  §§push(this.component);
                  if(_loc1_ && _loc2_)
                  {
                  }
                  addr98:
                  §§pop().addEventListener(ViewmodeGroupComponent.EVENT_POLICE_SELECTED,this.heatmapSelectionChanged);
                  addr96:
               }
               addr89:
               §§pop().addEventListener(§§pop(),this.heatmapSelectionChanged);
               if(_loc2_)
               {
                  §§goto(addr96);
                  §§push(this.component);
               }
            }
            §§push(ViewmodeGroupComponent.EVENT_NONE_SELECTED);
            if(_loc2_ || _loc2_)
            {
               §§goto(addr89);
            }
            §§goto(addr98);
         }
      }
      
      private function heatmapSelectionChanged(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:OptionsMenuMediator = facade.retrieveMediator(OptionsMenuMediator.NAME) as OptionsMenuMediator;
         var _loc3_:* = param1.type;
         if(_loc4_)
         {
            §§push(ViewmodeGroupComponent.EVENT_FIRE_SELECTED);
            if(_loc4_)
            {
               if(§§pop() === _loc3_)
               {
                  if(!_loc5_)
                  {
                     §§push(0);
                     if(_loc5_)
                     {
                     }
                  }
                  else
                  {
                     addr314:
                     §§push(2);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        addr322:
                     }
                  }
                  addr330:
               }
               else
               {
                  §§push(ViewmodeGroupComponent.EVENT_HOSPITAL_SELECTED);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr303:
                  if(§§pop() === _loc3_)
                  {
                     if(!_loc5_)
                     {
                        §§goto(addr314);
                     }
                  }
                  else
                  {
                     addr325:
                     if(ViewmodeGroupComponent.EVENT_POLICE_SELECTED !== _loc3_)
                     {
                        §§push(4);
                     }
                  }
               }
               §§goto(addr335);
            }
            if(§§pop() === _loc3_)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(1);
                  if(!_loc4_)
                  {
                     §§goto(addr322);
                  }
               }
               §§goto(addr335);
            }
            else
            {
               §§push(ViewmodeGroupComponent.EVENT_NONE_SELECTED);
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr303);
               }
               §§goto(addr325);
            }
         }
         §§push(3);
         if(!_loc5_)
         {
            §§goto(addr330);
         }
         addr335:
         switch(§§pop())
         {
            case 0:
               §§push(_loc2_.component);
               if(!(_loc5_ && Boolean(param1)))
               {
                  if(!§§pop().subMenueBasement.selected)
                  {
                     if(!_loc5_)
                     {
                        §§push(_loc2_.component);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§pop().subMenueBasement.selected = true;
                           if(_loc4_ || Boolean(_loc3_))
                           {
                           }
                           addr231:
                           _loc2_.component.subMenueBasement.selected = true;
                           if(!_loc5_)
                           {
                              addr241:
                              this._cookieProxy.userdata.lastViewedHeatMap = ServerTagConstants.POLICE_DEPARTMENT;
                              addr236:
                              if(!_loc5_)
                              {
                                 addr244:
                                 sendNotification(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP,ServerTagConstants.POLICE_DEPARTMENT);
                                 if(!_loc5_)
                                 {
                                    addr252:
                                 }
                              }
                           }
                           break;
                        }
                        addr109:
                        if(!§§pop().subMenueBasement.selected)
                        {
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              addr119:
                              §§push(_loc2_.component);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§pop().subMenueBasement.selected = true;
                                 if(_loc4_ || Boolean(_loc3_))
                                 {
                                 }
                                 §§goto(addr236);
                              }
                              else
                              {
                                 addr188:
                                 if(§§pop().subMenueBasement.selected)
                                 {
                                    if(_loc4_)
                                    {
                                       §§push(_loc2_.component);
                                       if(_loc5_)
                                       {
                                       }
                                       §§goto(addr231);
                                    }
                                    break;
                                 }
                                 addr202:
                                 sendNotification(ApplicationNotificationConstants.HIDE_HEATMAP);
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    addr213:
                                    break;
                                 }
                              }
                              §§goto(addr231);
                           }
                           §§goto(addr252);
                        }
                     }
                     sendNotification(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP,ServerTagConstants.HOSPITAL);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(this._cookieProxy);
                        if(_loc4_ || Boolean(this))
                        {
                           addr167:
                           §§push(§§pop().userdata);
                           if(_loc4_)
                           {
                              addr170:
                              §§push(ServerTagConstants.HOSPITAL);
                              if(_loc4_ || Boolean(this))
                              {
                                 addr179:
                                 §§pop().lastViewedHeatMap = §§pop();
                                 if(_loc4_)
                                 {
                                    break;
                                 }
                                 §§goto(addr213);
                              }
                           }
                        }
                        §§goto(addr241);
                     }
                     else
                     {
                        §§goto(addr231);
                     }
                  }
                  sendNotification(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP,ServerTagConstants.FIRE_DEPARTMENT);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     §§push(this._cookieProxy);
                     if(!_loc5_)
                     {
                        §§push(§§pop().userdata);
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(ServerTagConstants.FIRE_DEPARTMENT);
                           if(!_loc5_)
                           {
                              §§pop().lastViewedHeatMap = §§pop();
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 break;
                              }
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr170);
                     }
                     §§goto(addr167);
                  }
                  §§goto(addr119);
               }
               addr197:
               §§pop().subMenueBasement.selected = false;
               if(!_loc5_)
               {
                  §§goto(addr202);
               }
               §§goto(addr213);
            case 1:
               §§push(_loc2_.component);
               if(_loc4_ || Boolean(_loc3_))
               {
                  §§goto(addr109);
               }
               §§goto(addr197);
            case 2:
               §§push(_loc2_.component);
               if(!_loc5_)
               {
                  §§goto(addr188);
               }
               else
               {
                  addr224:
                  if(!§§pop().subMenueBasement.selected)
                  {
                     if(!_loc5_)
                     {
                        §§goto(addr231);
                     }
                     §§goto(addr244);
                  }
               }
               §§goto(addr241);
            case 3:
               §§push(_loc2_.component);
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr224);
               }
               §§goto(addr231);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               addr93:
               §§push(ViewmodeGroupComponent.EVENT_FIRE_SELECTED);
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().removeEventListener(§§pop(),this.heatmapSelectionChanged);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.component);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr89:
                     §§push(ViewmodeGroupComponent.EVENT_NONE_SELECTED);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr102);
                  }
                  addr98:
                  addr102:
                  §§pop().removeEventListener(§§pop(),this.heatmapSelectionChanged);
                  return;
                  §§push(this.component);
                  §§push(ViewmodeGroupComponent.EVENT_POLICE_SELECTED);
               }
               §§pop().removeEventListener(§§pop(),this.heatmapSelectionChanged);
               if(!_loc2_)
               {
                  §§goto(addr98);
               }
               §§goto(addr102);
            }
            §§push(ViewmodeGroupComponent.EVENT_HOSPITAL_SELECTED);
            if(_loc1_ || _loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.heatmapSelectionChanged);
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            §§goto(addr93);
         }
         §§push(this.component);
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr89);
         }
         §§goto(addr98);
      }
   }
}

