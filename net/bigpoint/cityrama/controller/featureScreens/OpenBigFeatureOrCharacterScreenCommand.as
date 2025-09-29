package net.bigpoint.cityrama.controller.featureScreens
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.featureScreens.vo.BigFeatureScreenVO;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureCharacterScreenVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.featureScreens.BigFeatureScreenMediator;
   import net.bigpoint.cityrama.view.featureScreens.FeatureCharacterScreenMediator;
   import net.bigpoint.cityrama.view.featureScreens.ui.components.BigFeatureScreenPopup;
   import net.bigpoint.cityrama.view.featureScreens.ui.components.FeatureCharacterScreen;
   import net.bigpoint.cityrama.view.quest.InfrastructureIntroductionScreenMediator;
   import net.bigpoint.cityrama.view.quest.ui.components.InfrastructureIntroScreen;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenBigFeatureOrCharacterScreenCommand extends SimpleCommand implements ICommand
   {
      private var _featP:FeatureScreenProxy;
      
      public function OpenBigFeatureOrCharacterScreenCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:Object = param1.getBody();
         var _loc3_:Boolean = Boolean(_loc2_.quest);
         var _loc4_:int = int(_loc2_.screen);
         var _loc5_:int = int(_loc2_.feature);
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            §§push(_loc4_);
            if(_loc7_)
            {
               if(§§pop())
               {
                  if(_loc7_)
                  {
                     this.openCharacterScreen(_loc4_,_loc3_);
                     if(_loc7_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
            }
            §§goto(addr69);
         }
         addr69:
         if(§§pop())
         {
            if(!(_loc6_ && Boolean(param1)))
            {
               §§goto(addr77);
            }
         }
         addr77:
         this.openBigFeatureScreen(_loc5_,_loc3_);
         _loc5_;
      }
      
      private function openBigFeatureScreen(param1:int, param2:Boolean) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.FEATURE_POPUP);
         if(_loc6_)
         {
            _loc3_.modal = true;
            if(_loc5_ && param2)
            {
            }
            §§goto(addr54);
         }
         _loc3_.viewClass = BigFeatureScreenPopup;
         if(_loc6_ || Boolean(_loc3_))
         {
            _loc3_.mediatorClass = BigFeatureScreenMediator;
            if(_loc6_)
            {
               addr54:
               _loc3_.mediatorName = BigFeatureScreenMediator.NAME;
               if(_loc6_)
               {
                  addr60:
                  §§push(_loc3_);
                  §§push(param2);
                  if(_loc6_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().openedByUserAxn = §§pop();
               }
               var _loc4_:BigFeatureScreenVO = this.featureScreenProxy.getBigFeatureScreenVo(param1);
               if(_loc4_)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     _loc3_.data = {
                        "feature":_loc4_,
                        "quest":param2
                     };
                     if(_loc6_)
                     {
                     }
                  }
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
               }
               return;
            }
         }
         §§goto(addr60);
      }
      
      private function openCharacterScreen(param1:int, param2:Boolean) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:FeatureCharacterScreenVo = null;
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.FEATURE_POPUP);
         if(_loc5_ || param2)
         {
            _loc3_.modal = true;
            if(!_loc6_)
            {
               §§push(_loc3_);
               §§push(param2);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(!§§pop());
               }
               §§pop().openedByUserAxn = §§pop();
               if(!(_loc6_ && Boolean(this)))
               {
                  if(param1 == QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION)
                  {
                     if(_loc6_)
                     {
                     }
                  }
                  else
                  {
                     _loc3_.viewClass = FeatureCharacterScreen;
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        addr99:
                        _loc3_.mediatorClass = FeatureCharacterScreenMediator;
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr147);
                     }
                  }
                  _loc4_ = this.featureScreenProxy.getFeatureCharacterScreenVo(param1);
                  §§goto(addr115);
               }
               §§goto(addr109);
            }
            _loc3_.viewClass = InfrastructureIntroScreen;
            if(!_loc6_)
            {
               _loc3_.mediatorClass = InfrastructureIntroductionScreenMediator;
               if(_loc5_)
               {
               }
               addr109:
               _loc3_.mediatorName = FeatureCharacterScreenMediator.NAME;
               if(!_loc6_)
               {
                  addr115:
                  if(_loc5_ || param2)
                  {
                     _loc3_.data = {
                        "quest":param2,
                        "vo":_loc4_
                     };
                  }
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
                  §§goto(addr147);
               }
               addr147:
               return;
            }
            §§goto(addr99);
         }
         _loc3_.mediatorName = InfrastructureIntroductionScreenMediator.NAME;
         if(!_loc6_)
         {
            _loc3_.data = {"quest":param2};
            if(_loc5_)
            {
               §§goto(addr115);
            }
         }
         §§goto(addr99);
      }
      
      private function get featureScreenProxy() : FeatureScreenProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._featP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._featP = facade.retrieveProxy(FeatureScreenProxy.NAME) as FeatureScreenProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._featP;
         return §§pop();
      }
   }
}

