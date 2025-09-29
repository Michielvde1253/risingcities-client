package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import mx.controls.Alert;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.game.KeyboardInputActionProxy;
   import net.bigpoint.cityrama.view.common.skins.MiniLayerSkin;
   import net.bigpoint.cityrama.view.hud.HUDMediator;
   import net.bigpoint.cityrama.view.mainMenu.MainMenuMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ConnectionLostMiniLayer;
   import net.bigpoint.cityrama.view.quest.QuestSideMenuMediator;
   import net.bigpoint.cityrama.view.settingsbar.SettingsBarMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ConnectionLostMiniLayerMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ConnectionLostMiniLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ConnectionLostMiniLayerMediator)
      {
         NAME = "ConnectionLostMiniLayerMediator";
      }
      
      public function ConnectionLostMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
               this.addListener();
               if(!(_loc3_ && Boolean(this)))
               {
                  addr70:
                  §§push(this.componentSkin);
                  if(_loc4_)
                  {
                     §§push(§§pop().closeButton);
                     if(_loc4_)
                     {
                        §§push(false);
                        if(_loc4_ || Boolean(param1))
                        {
                           §§pop().visible = §§pop();
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                        addr72:
                        §§pop().includeInLayout = §§pop();
                     }
                     addr71:
                     §§goto(addr72);
                     §§push(false);
                  }
                  §§goto(addr71);
                  §§push(§§pop().closeButton);
               }
            }
            return;
         }
         §§goto(addr70);
         §§push(this.componentSkin);
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.component.addEventListener(Event.CLOSE,this.finalCall);
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.component.removeEventListener(Event.CLOSE,this.finalCall);
            if(!_loc1_)
            {
               super.onRemove();
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            (facade.retrieveMediator(MainMenuMediator.NAME) as MainMenuMediator).kill();
            if(!(_loc2_ && _loc1_))
            {
               (facade.retrieveMediator(HUDMediator.NAME) as HUDMediator).kill();
               if(_loc1_)
               {
                  (facade.retrieveMediator(SettingsBarMediator.NAME) as SettingsBarMediator).kill();
                  if(_loc1_ || _loc2_)
                  {
                     (facade.retrieveMediator(QuestSideMenuMediator.NAME) as QuestSideMenuMediator).kill();
                     if(_loc1_ || Boolean(this))
                     {
                        (facade.retrieveProxy(KeyboardInputActionProxy.NAME) as KeyboardInputActionProxy).isEnabled = false;
                        if(_loc1_ || _loc1_)
                        {
                        }
                        §§goto(addr114);
                     }
                  }
                  addr105:
                  ExternalInterface.call("closeMarketPlace()");
                  if(_loc2_)
                  {
                  }
                  §§goto(addr114);
               }
            }
            §§goto(addr114);
         }
         if(ExternalInterface.available)
         {
            if(_loc1_ || _loc2_)
            {
               §§goto(addr105);
            }
         }
         else
         {
            Alert.show("ExternalInterface.call(\'closeMarketPlace()\') - Only Live");
         }
         addr114:
      }
      
      public function get component() : ConnectionLostMiniLayer
      {
         return super.viewComponent as ConnectionLostMiniLayer;
      }
      
      public function get componentSkin() : MiniLayerSkin
      {
         var _loc1_:ConnectionLostMiniLayer = super.viewComponent as ConnectionLostMiniLayer;
         return _loc1_.skin as MiniLayerSkin;
      }
   }
}

