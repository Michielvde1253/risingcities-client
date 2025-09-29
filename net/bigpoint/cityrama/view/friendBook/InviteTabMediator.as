package net.bigpoint.cityrama.view.friendBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.model.friends.FriendBookConstants;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBook;
   import net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent.FriendTemplateInvite;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   
   public class InviteTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "InviteMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "InviteMediator";
      }
      
      private var _component:Group;
      
      private var _soundProxy:SoundProxy;
      
      public function InviteTabMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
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
            if(_loc1_ || _loc2_)
            {
               this.prepareProxies();
            }
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         }
      }
      
      override public function getMediatorName() : String
      {
         return InviteTabMediator.NAME;
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.setInitialValues();
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         this.setupListeners();
         addr27:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.container);
            if(_loc2_ || _loc1_)
            {
               addr62:
               §§push(FriendBookConstants.EVENT_FRIEND_BUTTON_INGAME_INVITE);
               if(!_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.openInviteMiniLayer);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this.container);
                  }
               }
               §§pop().addEventListener(§§pop(),this.openInviteSlayerInvite);
            }
            §§goto(addr62);
            §§push(FriendBookConstants.EVENT_FRIEND_BUTTON_SLAYER_EMAIL);
         }
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(!this._component)
            {
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr55);
         }
         this._component = new FriendTemplateInvite();
         if(_loc1_ || Boolean(this))
         {
            addr55:
            this.container.content.addElement(this._component);
            §§goto(addr61);
         }
         addr61:
      }
      
      public function get container() : FriendBook
      {
         return super.viewComponent as FriendBook;
      }
      
      public function get component() : Group
      {
         return this._component;
      }
      
      private function openInviteMiniLayer(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            param1.stopImmediatePropagation();
            if(_loc3_ || Boolean(this))
            {
               this._soundProxy.playButtonClick();
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr51);
         }
         facade.sendNotification(MiniLayerConstants.OPEN_MINI_FRIENDINVITE);
         addr51:
      }
      
      private function openInviteSlayerInvite(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.stopImmediatePropagation();
            if(!_loc2_)
            {
               this._soundProxy.playButtonClick();
               if(_loc3_)
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_SLAYER_EMAIL_DIALOG);
               }
            }
         }
      }
   }
}

