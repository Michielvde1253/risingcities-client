package net.bigpoint.cityrama.view.mainMenu
{
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.CursorGroupComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CursorMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "CursorMenuMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "CursorMenuMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      public function CursorMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr49);
         }
         this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         if(!(_loc1_ && Boolean(this)))
         {
            this.setupListeners();
         }
         addr49:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.onRemove();
            if(!_loc1_)
            {
               this.removeListeners();
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return CursorMenuMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.APPLICATION_MODE_NORMAL_INITIALIZE,ApplicationNotificationConstants.APPLICATION_MODE_BUILD_INITIALIZE,ApplicationNotificationConstants.APPLICATION_MODE_DESTROY_INITIALIZE,ApplicationNotificationConstants.APPLICATION_MODE_MOVE_INITIALIZE,ApplicationNotificationConstants.POPUP_REMOVE,ApplicationNotificationConstants.POPUP_REMOVE_ALL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
         §§push(this.component);
         if(_loc4_ || Boolean(_loc2_))
         {
            §§pop().tools.selection = null;
            if(_loc4_ || Boolean(param1))
            {
               §§push(this.component);
               if(_loc4_ || Boolean(this))
               {
                  addr67:
                  §§push(false);
                  if(!_loc3_)
                  {
                     §§pop().visible = §§pop();
                     if(_loc4_)
                     {
                        §§push(this.component);
                     }
                  }
                  §§pop().includeInLayout = §§pop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr81);
               }
            }
            addr81:
            return;
         }
         §§goto(addr67);
         §§push(false);
      }
      
      public function get component() : CursorGroupComponent
      {
         return super.viewComponent as CursorGroupComponent;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.component);
            if(_loc2_ || _loc2_)
            {
               §§pop().hipButton.addEventListener(MouseEvent.CLICK,this.handleHIPClick);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr66:
                  §§pop().removeButton.addEventListener(MouseEvent.CLICK,this.handleRemoveClick);
                  §§goto(addr72);
               }
            }
            §§pop().moveButton.addEventListener(MouseEvent.CLICK,this.handleMoveClick);
            if(_loc1_)
            {
            }
            addr72:
            return;
         }
         §§goto(addr66);
         §§push(this.component);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_ || _loc2_)
            {
               §§pop().hipButton.removeEventListener(MouseEvent.CLICK,this.handleHIPClick);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr70:
                  §§pop().removeButton.removeEventListener(MouseEvent.CLICK,this.handleRemoveClick);
               }
               addr68:
               §§goto(addr70);
               §§push(this.component);
            }
            §§pop().moveButton.removeEventListener(MouseEvent.CLICK,this.handleMoveClick);
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr68);
            }
         }
      }
      
      private function handleHIPClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(!_loc4_)
         {
            _loc2_.mode = ApplicationModeProxy.MODE_IMPROVEMENT;
         }
      }
      
      private function handleMoveClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.mode = ApplicationModeProxy.MODE_MOVE;
         }
      }
      
      private function handleRemoveClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(_loc3_)
         {
            _loc2_.mode = ApplicationModeProxy.MODE_DESTROY;
         }
      }
   }
}

