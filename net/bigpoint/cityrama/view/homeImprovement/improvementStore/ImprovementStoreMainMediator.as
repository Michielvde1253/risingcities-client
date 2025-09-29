package net.bigpoint.cityrama.view.homeImprovement.improvementStore
{
   import flash.events.Event;
   import mx.events.ItemClickEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ImprovementStoreMainMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ImprovementStoreMainMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "ImprovementStoreMainMediator";
      }
      
      public function ImprovementStoreMainMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.setImprovementBoosterData();
            if(!(_loc1_ && _loc1_))
            {
               this.setupListener();
            }
         }
      }
      
      public function removeRelevantListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.removeListener();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.removeListener();
            if(_loc2_ || Boolean(this))
            {
               sendNotification(VirtualTaskNotificationInterest.IMPROVEMENT_SHOP_CLOSED);
               if(_loc2_ || _loc2_)
               {
                  super.onRemove();
               }
            }
         }
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().addEventListener(ItemClickEvent.ITEM_CLICK,this.handleSlotClick);
               if(_loc2_)
               {
               }
               §§goto(addr45);
            }
            §§goto(addr40);
         }
         addr40:
         §§pop().addEventListener(PaperPopupWindow.BACK,this.handleBackClick);
         addr45:
         this.component;
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().removeEventListener(ItemClickEvent.ITEM_CLICK,this.handleSlotClick);
               if(_loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(PaperPopupWindow.BACK,this.handleBackClick);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.IMPROVEMENT_STORE_CLEAN_CONTENT,ApplicationNotificationConstants.IMPROVEMENT_STORE_UPDATE_REWARDS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.getName());
         if(!(_loc5_ && _loc3_))
         {
            §§push(§§pop() as String);
         }
         var _loc2_:* = §§pop();
         var _loc3_:* = _loc2_;
         if(!_loc5_)
         {
            §§push(ApplicationNotificationConstants.IMPROVEMENT_STORE_CLEAN_CONTENT);
            if(!_loc5_)
            {
               §§goto(addr91);
            }
            addr91:
            §§push(_loc3_);
            if(_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.IMPROVEMENT_STORE_UPDATE_REWARDS);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr100:
            switch(§§pop())
            {
               case 0:
                  this.cleanContainers();
                  if(_loc4_ || Boolean(param1))
                  {
                     break;
                  }
                  addr55:
                  break;
               case 1:
                  this.showRewardAnimation();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr55);
                  }
            }
            return;
            §§push(_loc3_);
         }
         §§push(1);
         if(_loc5_)
         {
         }
         §§goto(addr100);
      }
      
      private function showRewardAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.IMPROVEMENT_STORE_ANIMATION,{"container":this.component});
            if(!(_loc2_ && Boolean(this)))
            {
               this.component.showBackButton = true;
            }
         }
      }
      
      private function handleSlotClick(param1:ItemClickEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:BoosterpackVo = param1.item as BoosterpackVo;
         if(_loc4_ || Boolean(_loc2_))
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(!_loc3_)
            {
               facade.sendNotification(ApplicationNotificationConstants.IMPROVEMENT_STORE_CONTENT_CHANGED,{
                  "container":this.component,
                  "content":_loc2_.slotId
               });
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         this.component.showBackButton = true;
         addr69:
      }
      
      private function handleBackClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.IMPROVEMENT_STORE_CONTENT_CHANGED,{
               "container":this.component,
               "content":null
            });
            if(_loc3_)
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         this.component.showBackButton = false;
         addr62:
      }
      
      private function get component() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      private function setImprovementBoosterData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.IMPROVEMENT_STORE_CONTENT_CHANGED,{
               "container":this.component,
               "content":null
            });
            if(!_loc1_)
            {
               this.component.showBackButton = false;
            }
         }
      }
      
      private function cleanContainers() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               if(§§pop().contentGroup)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.component);
                  }
               }
            }
            §§pop().contentGroup.removeAllElements();
         }
      }
   }
}

