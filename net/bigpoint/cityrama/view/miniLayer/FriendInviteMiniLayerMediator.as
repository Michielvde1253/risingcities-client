package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.friends.FriendBookConstants;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.FriendMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FriendInviteMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "FriendInviteMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "FriendInviteMiniLayerMediator";
      }
      
      private var _soundProxy:SoundProxy;
      
      public function FriendInviteMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.onRegister();
            if(_loc2_)
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr49);
            }
         }
         this.addListener();
         addr49:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FRIEND_INVITE_FAIL,ApplicationNotificationConstants.FRIEND_INVITE_SUCCESS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:* = param1.getName();
         if(_loc5_)
         {
            §§push(ApplicationNotificationConstants.FRIEND_INVITE_FAIL);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(_loc3_);
               if(_loc5_)
               {
                  §§goto(addr144);
               }
               §§goto(addr143);
            }
            addr143:
            if(§§pop() === §§pop())
            {
               addr144:
               if(§§pop() === §§pop())
               {
                  if(_loc5_ || Boolean(param1))
                  {
                  }
                  §§goto(addr157);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.FRIEND_INVITE_SUCCESS);
               }
               §§push(1);
               if(_loc4_ && _loc2_)
               {
               }
               §§goto(addr157);
            }
            else
            {
               §§push(2);
            }
            addr157:
            switch(§§pop())
            {
               case 0:
                  §§push(param1.getBody() as Boolean);
                  if(!(_loc4_ && _loc2_))
                  {
                     _loc2_ = §§pop();
                     addr101:
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§push(_loc2_);
                     }
                     break;
                  }
                  if(!§§pop())
                  {
                     addr93:
                     §§push(this.component);
                     if(!(_loc5_ || Boolean(param1)))
                     {
                        addr91:
                        §§push(FriendBookConstants.EVENT_DATA_INVITE_SUCCESS);
                     }
                     §§pop().setData(§§pop());
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§goto(addr101);
                     }
                     break;
                  }
                  if(!_loc4_)
                  {
                     §§push(this.component);
                     if(!_loc4_)
                     {
                        §§push(FriendBookConstants.EVENT_DATA_INVITE_FAIL_ALLREADY_THERE);
                        if(!_loc4_)
                        {
                           §§pop().setData(§§pop());
                           if(_loc4_ && _loc2_)
                           {
                           }
                        }
                        addr87:
                        break;
                     }
                     addr84:
                     §§pop().setData(§§pop());
                     if(_loc5_)
                     {
                        §§goto(addr87);
                     }
                  }
                  §§goto(addr101);
                  §§push(FriendBookConstants.EVENT_DATA_INVITE_FAIL);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr84);
                  }
                  else
                  {
                     §§goto(addr93);
                  }
               case 1:
                  §§goto(addr91);
                  §§push(this.component);
            }
            return;
            §§push(_loc3_);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         §§goto(addr157);
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc2_)
            {
               §§pop().inviteButton.addEventListener(MouseEvent.CLICK,this.onInviteAction);
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().addEventListener(Event.CLOSE,this.finalCall);
         addr51:
         this.component;
      }
      
      private function onInviteAction(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:String = this.component.valueLabel.text as String;
         if(_loc3_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_PLAYER_INVITE_FRIEND,_loc2_);
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
            §§goto(addr35);
         }
         addr35:
         §§pop().inviteButton.removeEventListener(MouseEvent.CLICK,this.onInviteAction);
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
         addr49:
         this.component;
      }
      
      public function setData(param1:Object) : void
      {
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
            }
            §§goto(addr27);
         }
         this.component.inviteButton.removeEventListener(MouseEvent.CLICK,this.onInviteAction);
         addr27:
      }
      
      public function get component() : FriendMiniLayer
      {
         return super.viewComponent as FriendMiniLayer;
      }
   }
}

