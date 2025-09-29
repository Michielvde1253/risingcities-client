package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.assistants.AssistViewProxy;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolOptionVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.PatrolOptionsItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.ui.PatrolMiniLayer;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PatrolMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "PatrolMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "PatrolMiniLayerMediator";
      }
      
      private var _data:Vector.<PatrolOptionVo>;
      
      public function PatrolMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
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
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  addr78:
                  §§pop().addEventListener(PatrolOptionsItemRenderer.OPEN_TREASURY,this.onOpenTreasury);
               }
               §§goto(addr81);
            }
            §§push(PatrolOptionsItemRenderer.PATROL_SELECTED);
            if(!_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.onHire);
               if(_loc2_ || _loc1_)
               {
               }
               addr81:
               return;
            }
         }
         §§goto(addr78);
         §§push(this.component);
      }
      
      private function onHire(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopPropagation();
            if(!(_loc2_ && _loc2_))
            {
               if(param1.target is PatrolOptionsItemRenderer)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr58:
                  StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
                  if(!(_loc2_ && _loc3_))
                  {
                     addr76:
                     facade.sendNotification(ApplicationNotificationConstants.BUY_ASSIST,PatrolOptionsItemRenderer(param1.target).assistConfigId);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr95);
               }
               §§goto(addr92);
            }
         }
         if(PatrolOptionsItemRenderer(param1.target).assistConfigId != -1)
         {
            if(_loc3_)
            {
               §§goto(addr58);
            }
            §§goto(addr76);
         }
         addr92:
         this.handleClose(null);
         addr95:
      }
      
      private function onOpenTreasury(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            param1.stopPropagation();
            if(_loc2_ || _loc3_)
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleClose(param1:Event) : void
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                     §§push(PatrolOptionsItemRenderer.PATROL_SELECTED);
                     if(!_loc2_)
                     {
                        §§pop().removeEventListener(§§pop(),this.onHire);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr79);
                     }
                     §§goto(addr67);
                  }
               }
            }
            addr65:
            addr67:
            §§pop().removeEventListener(§§pop(),this.onOpenTreasury);
            if(!(_loc2_ && _loc2_))
            {
               super.onRemove();
            }
            addr79:
            return;
            §§push(PatrolOptionsItemRenderer.OPEN_TREASURY);
         }
         §§goto(addr65);
         §§push(this.component);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 is Vector.<PatrolOptionVo>)
            {
               if(!_loc2_)
               {
                  this._data = param1 as Vector.<PatrolOptionVo>;
                  if(_loc3_)
                  {
                     this.component.data = this._data;
                  }
               }
            }
         }
      }
      
      public function get component() : PatrolMiniLayer
      {
         return super.viewComponent as PatrolMiniLayer;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:AssistViewProxy = null;
         var _loc3_:* = param1.getName();
         if(_loc5_ || Boolean(_loc2_))
         {
            §§goto(addr77);
         }
         §§push(0);
         if(_loc4_ && Boolean(_loc3_))
         {
         }
         addr77:
         if(ApplicationNotificationConstants.REALCURRENCY_CHANGED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = AssistViewProxy(facade.retrieveProxy(AssistViewProxy.NAME));
               if(_loc5_)
               {
                  this.setData(_loc2_.getPatrolOptions());
               }
         }
      }
   }
}

