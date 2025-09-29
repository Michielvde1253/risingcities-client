package net.bigpoint.cityrama.view.boosterpackstore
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
   
   public class BoosterpackStoreMainMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "BoosterpackStoreMainMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && BoosterpackStoreMainMediator))
      {
         NAME = "BoosterpackStoreMainMediator";
      }
      
      public function BoosterpackStoreMainMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.setBoosterData();
            if(!(_loc2_ && _loc1_))
            {
               this.setupListener();
            }
         }
      }
      
      public function removeRelevantListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.removeListener();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.onRemove();
            if(!(_loc1_ && _loc1_))
            {
               this.removeListener();
               if(!_loc1_)
               {
                  sendNotification(VirtualTaskNotificationInterest.BOOSTERPACK_STORE_CLOSED);
               }
            }
         }
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_ || Boolean(this))
            {
               §§pop().addEventListener(ItemClickEvent.ITEM_CLICK,this.handleSlotClick);
               if(_loc1_ || _loc1_)
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(PaperPopupWindow.BACK,this.handleBackClick);
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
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
         return [ApplicationNotificationConstants.BOOSTERPACKBOOK_UPDATE_REWARD,ApplicationNotificationConstants.BOOSTERPACKBOOK_CLEAN_CONTENT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.getName());
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(§§pop() as String);
         }
         var _loc2_:* = §§pop();
         var _loc3_:* = _loc2_;
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.BOOSTERPACKBOOK_UPDATE_REWARD);
            if(_loc5_ || _loc3_)
            {
               §§goto(addr97);
            }
            addr97:
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(param1)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc5_ || _loc3_)
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr106);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.BOOSTERPACKBOOK_CLEAN_CONTENT);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr106:
            switch(§§pop())
            {
               case 0:
                  this.showRewardAnimation();
                  if(_loc4_)
                  {
                  }
                  break;
               case 1:
                  this.cleanContainers();
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     break;
                  }
            }
            return;
            §§push(_loc3_);
         }
         §§push(1);
         if(_loc4_)
         {
         }
         §§goto(addr106);
      }
      
      private function get component() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      private function showRewardAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_ANIMATION,{"container":this.component});
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr41);
         }
         this.component.showBackButton = true;
         addr41:
      }
      
      public function setBoosterData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
               "container":this.component,
               "content":null
            });
            if(_loc1_)
            {
               this.component.showBackButton = false;
            }
         }
      }
      
      private function handleSlotClick(param1:ItemClickEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:BoosterpackVo = param1.item as BoosterpackVo;
         if(!(_loc3_ && Boolean(param1)))
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(_loc4_)
            {
            }
            §§goto(addr68);
         }
         facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
            "container":this.component,
            "content":_loc2_.slotId,
            "type":_loc2_.type
         });
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr68);
         }
         addr68:
         this.component.showBackButton = true;
      }
      
      private function handleBackClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,{
               "container":this.component,
               "content":null
            });
            if(!(_loc3_ && Boolean(param1)))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(_loc3_)
               {
               }
            }
            this.component.showBackButton = false;
         }
      }
      
      private function cleanContainers() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               if(§§pop().contentGroup)
               {
                  if(_loc2_)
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

