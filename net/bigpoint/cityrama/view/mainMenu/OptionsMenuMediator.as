package net.bigpoint.cityrama.view.mainMenu
{
   import flash.display.StageDisplayState;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LayoutProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.*;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class OptionsMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "OptionsMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         NAME = "OptionsMenuMediator";
      }
      
      private var _optionsProxy:OptionsMenuProxy;
      
      private var _localStorageProxy:LocalStorageProxy;
      
      private var _layoutProxy:LayoutProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _basementViewProxy:BasementViewProxy;
      
      public function OptionsMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRegister();
            if(_loc2_)
            {
               this.setupListeners();
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr52);
         }
         this.prepareProxies();
         if(_loc2_ || _loc2_)
         {
            this.prepareInitValues();
         }
         addr52:
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._optionsProxy = facade.retrieveProxy(OptionsMenuProxy.NAME) as OptionsMenuProxy;
            if(_loc2_ || _loc2_)
            {
               this._localStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
               if(_loc2_ || _loc1_)
               {
                  this._layoutProxy = facade.retrieveProxy(LayoutProxy.NAME) as LayoutProxy;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               §§goto(addr80);
            }
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         if(!_loc1_)
         {
            addr80:
            this._basementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
            §§goto(addr88);
         }
         addr88:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRemove();
            if(_loc1_)
            {
               this.removeListeners();
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return OptionsMenuMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FIELD_ZOOMED,ApplicationNotificationConstants.RESET_BASE_MODE,ApplicationNotificationConstants.LAYOUT_DISPLAYSTATE_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(this))
         {
            §§push(ApplicationNotificationConstants.FIELD_ZOOMED);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ || _loc3_))
                     {
                        addr191:
                        §§push(1);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.RESET_BASE_MODE);
                     if(_loc3_)
                     {
                     }
                     addr197:
                     if(§§pop() === _loc2_)
                     {
                        addr199:
                        §§push(2);
                        if(_loc3_ || Boolean(param1))
                        {
                           addr207:
                        }
                     }
                     else
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr212);
               }
               addr181:
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr191);
                  }
                  §§goto(addr212);
               }
               else
               {
                  §§goto(addr197);
                  §§push(ApplicationNotificationConstants.LAYOUT_DISPLAYSTATE_CHANGED);
               }
               §§goto(addr199);
            }
            §§push(_loc2_);
            if(_loc3_)
            {
               §§goto(addr181);
            }
            §§goto(addr197);
         }
         §§push(0);
         if(!_loc3_)
         {
            §§goto(addr207);
         }
         addr212:
         switch(§§pop())
         {
            case 0:
               §§push(this.component);
               if(_loc3_)
               {
                  §§pop().subMenueZoom.selected = this._optionsProxy.getOptionNavigationPointByName(OptionsMenuNavigationConstants.TOGGLE_ZOOM).selected;
                  if(!(_loc4_ && _loc3_))
                  {
                     break;
                  }
               }
               else
               {
                  addr40:
                  §§pop().subMenueBasement.selected = false;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(this._optionsProxy);
                     if(!_loc4_)
                     {
                        §§push(OptionsMenuNavigationConstants.TOGGLE_BASES);
                        if(_loc3_ || Boolean(param1))
                        {
                           §§push(false);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§pop().buttonChanged(§§pop(),§§pop());
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 this.handleBasementClick();
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    break;
                                 }
                                 addr114:
                                 §§push(this._optionsProxy);
                              }
                              break;
                           }
                           addr124:
                           §§pop().buttonChanged(§§pop(),§§pop());
                           if(_loc3_ || Boolean(_loc2_))
                           {
                           }
                           break;
                        }
                        addr118:
                        §§goto(addr124);
                        §§push(this._layoutProxy.displayState == StageDisplayState.FULL_SCREEN);
                     }
                     §§goto(addr118);
                     §§push(OptionsMenuNavigationConstants.TOGGLE_FULLSCREEN);
                  }
               }
               addr132:
               break;
            case 1:
               §§push(this.component);
               if(!_loc4_)
               {
                  §§goto(addr40);
               }
               else
               {
                  §§pop().subMenueFullscreen.selected = this._layoutProxy.displayState == StageDisplayState.FULL_SCREEN;
                  addr92:
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr114);
                  }
               }
               §§goto(addr132);
            case 2:
               §§goto(addr92);
               §§push(this.component);
         }
      }
      
      public function get component() : OptionsGroupComponent
      {
         return super.viewComponent as OptionsGroupComponent;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§pop().subMenueBasement.addEventListener(MouseEvent.CLICK,this.handleBasementClick);
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr123);
            }
            addr107:
            §§pop().subMenueZoom.addEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
            if(!_loc1_)
            {
               addr117:
               this.component.subMenueBasement.addEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
               addr115:
            }
            §§goto(addr123);
         }
         §§push(this.component);
         if(_loc2_ || _loc2_)
         {
            §§pop().subMenueFullscreen.addEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
            if(!(_loc1_ && _loc2_))
            {
               §§push(this.component);
               if(_loc2_)
               {
                  §§pop().subMenueMoreOptions.addEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§pop().subMenueSound.addEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        §§goto(addr115);
                     }
                     §§goto(addr117);
                  }
                  addr123:
                  return;
               }
            }
            §§push(this.component);
            if(_loc2_)
            {
            }
            §§goto(addr117);
         }
         §§goto(addr107);
      }
      
      private function handleBasementClick(param1:MouseEvent = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(param1)
            {
               if(!_loc3_)
               {
                  this._soundProxy.playButtonClick();
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  §§goto(addr117);
               }
            }
            §§push(this._basementViewProxy);
            if(!_loc3_)
            {
               §§push(§§pop().isBaseViewEnabled);
               if(_loc2_)
               {
                  if(§§pop() != this.component.subMenueBasement.selected)
                  {
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                     addr76:
                     §§push(this._basementViewProxy);
                     if(_loc2_)
                     {
                     }
                     addr95:
                     §§push(param1 == null);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(!§§pop());
                     }
                     §§pop().setByUserAxn = §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                        addr116:
                        this._basementViewProxy.changeBaseViewForAll();
                     }
                  }
                  §§goto(addr117);
               }
               addr81:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this._basementViewProxy);
                     if(_loc2_)
                     {
                        §§goto(addr95);
                     }
                     §§goto(addr116);
                  }
                  addr117:
                  return;
               }
               §§goto(addr116);
            }
            §§goto(addr81);
            §§push(§§pop().isBaseViewEnabled);
         }
         §§push(this._basementViewProxy);
         if(_loc2_ || _loc2_)
         {
            §§pop().isBaseViewEnabled = this.component.subMenueBasement.selected;
            if(_loc2_)
            {
               §§goto(addr76);
            }
         }
         §§goto(addr116);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().subMenueBasement.removeEventListener(MouseEvent.CLICK,this.handleBasementClick);
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr49);
            }
            §§pop().subMenueSound.removeEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr95);
            }
            §§goto(addr119);
         }
         §§push(this.component);
         if(!(_loc2_ && _loc1_))
         {
            §§pop().subMenueFullscreen.removeEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
            if(_loc1_)
            {
               §§goto(addr49);
            }
            §§goto(addr73);
         }
         addr49:
         §§push(this.component);
         if(_loc1_)
         {
            §§pop().subMenueMoreOptions.removeEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
            if(!(_loc2_ && Boolean(this)))
            {
               addr73:
               §§push(this.component);
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr106);
            }
            addr95:
            §§push(this.component);
            if(_loc1_)
            {
               §§goto(addr106);
            }
         }
         §§pop().subMenueBasement.removeEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
         addr106:
         §§pop().subMenueZoom.removeEventListener(MouseEvent.CLICK,this.optionSubButtonClicked);
         if(!(_loc2_ && _loc2_))
         {
            addr119:
            §§push(this.component);
         }
      }
      
      private function prepareInitValues() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§pop().subMenueSound.selected = this._localStorageProxy.isMainOptionSelected(OptionsMenuNavigationConstants.TOGGLE_SOUND);
               addr92:
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§pop().subMenueZoom.selected = false;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
                  addr111:
                  §§pop().subMenueSound.name = OptionsMenuNavigationConstants.TOGGLE_SOUND;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.component);
                     if(_loc1_ || _loc1_)
                     {
                        §§pop().subMenueZoom.name = OptionsMenuNavigationConstants.TOGGLE_ZOOM;
                        if(_loc1_ || _loc1_)
                        {
                        }
                        §§goto(addr155);
                     }
                     §§goto(addr151);
                  }
                  addr151:
                  §§pop().subMenueBasement.name = OptionsMenuNavigationConstants.TOGGLE_BASES;
                  addr155:
                  return;
                  §§push(this.component);
               }
               §§push(this.component);
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr111);
            }
            addr101:
            §§pop().subMenueMoreOptions.name = OptionsMenuNavigationConstants.TOGGLE_SETTINGS;
            if(_loc1_)
            {
               §§push(this.component);
               if(_loc1_)
               {
                  §§goto(addr111);
               }
               §§goto(addr151);
            }
            §§goto(addr111);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§pop().subMenueMoreOptions.selected = false;
            if(!(_loc2_ && _loc1_))
            {
               §§push(this.component);
               if(_loc1_)
               {
                  §§pop().subMenueBasement.selected = false;
                  if(!_loc2_)
                  {
                     §§push(this.component);
                     if(_loc1_)
                     {
                        §§pop().subMenueFullscreen.name = OptionsMenuNavigationConstants.TOGGLE_FULLSCREEN;
                        if(!_loc2_)
                        {
                           §§goto(addr92);
                        }
                     }
                  }
                  §§goto(addr155);
               }
               §§goto(addr101);
            }
            §§goto(addr111);
         }
         §§goto(addr151);
      }
      
      private function optionSubButtonClicked(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || _loc2_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:String = param1.target.name;
         §§push(this._localStorageProxy.isMainOptionSelected(_loc2_));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(_loc5_)
         {
            §§push(_loc2_);
            if(!_loc4_)
            {
               §§push(OptionsMenuNavigationConstants.TOGGLE_ZOOM);
               if(!_loc4_)
               {
                  if(§§pop() != §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(this._optionsProxy);
                        §§push(_loc2_);
                        §§push(_loc3_);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(!§§pop());
                        }
                        §§pop().buttonChanged(§§pop(),§§pop());
                        if(_loc5_ || Boolean(param1))
                        {
                        }
                        addr135:
                        facade.sendNotification(_loc2_,!_loc3_);
                        §§goto(addr140);
                     }
                     §§goto(addr123);
                  }
               }
               addr127:
               if(§§pop() != §§pop())
               {
                  if(_loc5_ || _loc3_)
                  {
                     §§goto(addr135);
                  }
               }
               §§goto(addr135);
            }
            addr125:
            §§goto(addr127);
            §§push(OptionsMenuNavigationConstants.TOGGLE_BASES);
         }
         §§push(_loc2_);
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(OptionsMenuNavigationConstants.TOGGLE_FULLSCREEN);
            if(_loc5_ || _loc3_)
            {
               if(§§pop() == §§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this._layoutProxy.changeDisplayState();
                     if(_loc5_ || Boolean(this))
                     {
                        addr123:
                        addr140:
                        return;
                     }
                  }
               }
               else
               {
                  §§push(_loc2_);
               }
               §§goto(addr135);
            }
            §§goto(addr127);
         }
         §§goto(addr125);
      }
   }
}

