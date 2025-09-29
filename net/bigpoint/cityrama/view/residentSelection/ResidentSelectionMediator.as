package net.bigpoint.cityrama.view.residentSelection
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentSelectionVo;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.residentSelection.ResidentSelectionEvent;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.residentSelection.ui.components.ResidentSelectionPopup;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ResidentSelectionMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ResidentSelectionMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "ResidentSelectionMediator";
      }
      
      private var _mainMenuPopedUpProxy:MainMenuPopedUpProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _residentSelectionData:ResidentSelectionVo;
      
      private var _closedBySelection:Boolean = false;
      
      public function ResidentSelectionMediator(param1:String, param2:ResidentSelectionPopup)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(_loc4_ && Boolean(this))
            {
            }
            addr75:
            §§push(this.component);
            if(!(_loc4_ && Boolean(this)))
            {
               addr84:
               §§push(ResidentSelectionEvent.OPEN_FEATURE_NEEDS);
               if(!(_loc4_ && _loc3_))
               {
                  §§pop().addEventListener(§§pop(),this.onOpenNeedFeatureScreen);
                  if(_loc3_ || _loc3_)
                  {
                     addr103:
                     §§push(this.component);
                     if(_loc3_)
                     {
                     }
                     addr132:
                     §§pop().addEventListener(ResidentSelectionEvent.RESIDENT_SELECTED,this.onResidentSelected);
                     addr130:
                  }
                  §§goto(addr135);
               }
               §§goto(addr118);
            }
            §§push(ResidentSelectionEvent.OPEN_FEATURE_UPGRADE);
            if(_loc3_)
            {
               addr118:
               §§pop().addEventListener(§§pop(),this.onOpenUpgradeFeatureScreen);
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr130);
                  §§push(this.component);
               }
               §§goto(addr135);
            }
            §§goto(addr132);
         }
         this._mainMenuPopedUpProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
         if(_loc3_)
         {
            this._mainMenuPopedUpProxy.activePoppupConnectedWithMainMenu = NAME;
            if(!_loc4_)
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc3_)
               {
               }
            }
            §§push(this.component);
            if(!_loc4_)
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc3_)
               {
                  §§goto(addr75);
               }
               addr135:
               return;
            }
            §§goto(addr84);
         }
         §§goto(addr103);
      }
      
      private function onResidentSelected(param1:ResidentSelectionEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._soundProxy);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().playButtonClick();
               if(_loc2_)
               {
                  §§push(this._residentSelectionData);
                  if(_loc2_)
                  {
                     §§goto(addr136);
                  }
                  if(§§pop().residential.residentialFieldObjectVo.isHarvestReady)
                  {
                     if(!_loc3_)
                     {
                        sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{
                           "vo":this._residentSelectionData.residential.billboardObjectVo,
                           "silent":true
                        });
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr136);
                  }
                  sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_SWAP_RESIDENT,{
                     "billboard":this._residentSelectionData.residential.billboardObjectVo,
                     "popType":param1.residentType
                  });
                  if(_loc2_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr136);
               }
               §§goto(addr133);
            }
            §§pop().playInaugurateResidential();
            if(!(_loc3_ && _loc3_))
            {
               addr133:
               this.handleClose(null);
            }
            §§goto(addr136);
         }
         sendNotification(ApplicationNotificationConstants.CHECK_MASTERY_TRAIT_SELECTION);
         if(!_loc3_)
         {
            §§goto(addr68);
         }
         addr136:
         if(!§§pop().isSwap)
         {
            if(!_loc3_)
            {
               sendNotification(ApplicationNotificationConstants.RESIDENT_SELECTED,{
                  "type":param1.residentType,
                  "resident":this._residentSelectionData.residential
               });
               if(!_loc3_)
               {
                  sendNotification(VirtualTaskNotificationInterest.RESIDENT_SELECTED_FOR_MOVEIN);
                  if(_loc2_)
                  {
                  }
                  addr68:
               }
               addr113:
               this._closedBySelection = true;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§push(this._soundProxy);
         }
         else
         {
            §§push(this._residentSelectionData);
         }
      }
      
      private function onOpenUpgradeFeatureScreen(param1:ResidentSelectionEvent) : void
      {
      }
      
      private function onOpenNeedFeatureScreen(param1:ResidentSelectionEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = new Object();
         if(!_loc3_)
         {
            _loc2_.feature = FeatureScreenProxy.FEATURE_NEEDS;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc2_.quest = false;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            sendNotification(ApplicationNotificationConstants.OPEN_FEATURESCREEN,_loc2_);
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.component);
            if(!_loc3_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            addr30:
            §§push(ResidentSelectionEvent.OPEN_FEATURE_NEEDS);
            if(!_loc3_)
            {
               §§pop().removeEventListener(§§pop(),this.onOpenNeedFeatureScreen);
               addr71:
               if(!_loc3_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     addr50:
                     §§push(ResidentSelectionEvent.OPEN_FEATURE_UPGRADE);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr75);
                  }
                  addr73:
                  addr75:
                  §§pop().removeEventListener(§§pop(),this.onResidentSelected);
                  if(!_loc3_)
                  {
                     addr80:
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
                     if(!_loc3_)
                     {
                        §§goto(addr88);
                     }
                  }
                  addr88:
                  this._mainMenuPopedUpProxy.activePoppupConnectedWithMainMenu = null;
                  return;
                  §§push(ResidentSelectionEvent.RESIDENT_SELECTED);
               }
               §§goto(addr73);
               §§push(this.component);
            }
            §§pop().removeEventListener(§§pop(),this.onOpenUpgradeFeatureScreen);
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr71);
            }
            §§goto(addr80);
         }
         §§push(this.component);
         if(!_loc3_)
         {
            §§goto(addr30);
         }
         §§goto(addr50);
      }
      
      public function get component() : ResidentSelectionPopup
      {
         return super.viewComponent as ResidentSelectionPopup;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1 != null)
            {
               if(_loc2_)
               {
                  this._residentSelectionData = param1 as ResidentSelectionVo;
                  if(_loc2_)
                  {
                  }
               }
               this.component.data = this._residentSelectionData;
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.onRemove();
            if(_loc1_)
            {
            }
            §§goto(addr41);
         }
         if(!this._closedBySelection)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr41);
            }
         }
         addr41:
         sendNotification(VirtualTaskNotificationInterest.RESIDENT_SELECTIONLAYER_CLOSED);
      }
   }
}

