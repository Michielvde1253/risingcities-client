package net.bigpoint.cityrama.model.menu
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.PopupProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MainMenuPopedUpProxy extends Proxy
   {
      public static const NAME:String = "MainMenuPopedUpProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "MainMenuPopedUpProxy";
      }
      
      private var _activePoppupConnectedWithMainMenu:String;
      
      private var _popupProxy:PopupProxy;
      
      public function MainMenuPopedUpProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(param1,param2);
            if(!(_loc3_ && Boolean(param1)))
            {
               this._popupProxy = PopupProxy(facade.retrieveProxy(PopupProxy.NAME));
            }
         }
      }
      
      public function get activePoppupConnectedWithMainMenu() : String
      {
         return this._activePoppupConnectedWithMainMenu;
      }
      
      public function set activePoppupConnectedWithMainMenu(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._activePoppupConnectedWithMainMenu = param1;
         }
      }
      
      public function removeCurrentOpenPopup() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PopupSettingsVo = null;
         if(_loc3_ || _loc2_)
         {
            if(this._activePoppupConnectedWithMainMenu)
            {
               if(_loc3_ || _loc2_)
               {
               }
               addr63:
               _loc1_ = this._popupProxy.getPopupSettings(this._activePoppupConnectedWithMainMenu);
               addr61:
               if(!(_loc2_ && _loc3_))
               {
                  if(_loc1_)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr99:
                  this._activePoppupConnectedWithMainMenu = null;
               }
               sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this._activePoppupConnectedWithMainMenu);
               if(_loc3_)
               {
                  §§goto(addr99);
               }
            }
            return;
         }
         §§push(this._popupProxy);
         if(!_loc2_)
         {
            if(!§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
                  this._popupProxy = PopupProxy(facade.retrieveProxy(PopupProxy.NAME));
               }
            }
            §§goto(addr61);
         }
         §§goto(addr63);
      }
   }
}

