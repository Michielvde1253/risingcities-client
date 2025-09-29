package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.improvement.ImprovementCursorProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementReplacementMiniLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.ImprovementReplacementMiniLayer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   
   public class ImprovementReplacementMiniLayerMediator extends Mediator implements IDataReceiverMediator
   {
      public static const NAME:String = "ImprovementReplacementMiniLayerMediator";
      
      public static const LINE_ID_0:uint = 0;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "ImprovementReplacementMiniLayerMediator";
         if(_loc2_)
         {
            LINE_ID_0 = 0;
         }
      }
      
      private var _data:ImprovementReplacementMiniLayerVo;
      
      private var _improCursorProxy:ImprovementCursorProxy;
      
      private var _cursorAttachedImprovementCID:Number;
      
      private var _reattach:Boolean = false;
      
      public function ImprovementReplacementMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.onRegister();
            if(_loc2_)
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this,UserInterfaceInfoLayerMediator.DELAY_SMOOTH));
               if(_loc1_ && _loc2_)
               {
               }
            }
            this._improCursorProxy = facade.retrieveProxy(ImprovementCursorProxy.NAME) as ImprovementCursorProxy;
            if(_loc2_)
            {
               if(this._improCursorProxy.currentSelectedImprovementCid != -1)
               {
                  if(_loc2_ || _loc1_)
                  {
                     this._cursorAttachedImprovementCID = this._improCursorProxy.currentSelectedImprovementCid;
                     if(_loc1_)
                     {
                     }
                     §§goto(addr97);
                  }
               }
            }
            sendNotification(ApplicationNotificationConstants.DETACH_IMPROVEMENT_FROM_CURSOR);
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         this.addListener();
         addr97:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc2_))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
                  §§push(this.component);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(ImprovementReplacementMiniLayer.REPLACE_IMPROVEMENT);
                     if(!_loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleReplace);
                        if(_loc1_ && _loc2_)
                        {
                        }
                        addr73:
                        §§push(this.component);
                        if(_loc2_)
                        {
                           §§goto(addr168);
                        }
                        §§goto(addr107);
                     }
                     §§pop().addEventListener(§§pop(),this.handleOpenTreasury);
                     if(_loc2_)
                     {
                        §§push(this.component);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr166);
                     }
                     §§goto(addr164);
                  }
               }
               §§push(this.component);
               if(_loc2_ || Boolean(this))
               {
                  addr107:
                  §§push(ImprovementReplacementMiniLayer.OPEN_TREASURY);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr168);
               }
               §§goto(addr138);
            }
            §§push(ImprovementReplacementMiniLayer.OLD_IMPRO_OVER);
            if(_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleImprovementOver);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr134);
               }
               §§goto(addr164);
            }
            addr168:
            §§push(ImprovementReplacementMiniLayer.KEEP_IMPROVEMENT);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.handleKeepImprovement);
               if(_loc2_)
               {
               }
               addr134:
               §§push(this.component);
               if(!_loc1_)
               {
                  addr138:
                  §§push(ImprovementReplacementMiniLayer.NEW_IMPRO_OVER);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr154:
                     §§pop().addEventListener(§§pop(),this.handleImprovementOver);
                     §§goto(addr171);
                  }
               }
               addr166:
               §§push(ImprovementReplacementMiniLayer.IMPRO_OUT);
            }
            §§pop().addEventListener(§§pop(),this.handleImprovementOut);
            §§goto(addr171);
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§push(ImprovementReplacementMiniLayer.RENEW_IMPROVEMENT);
            if(!_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleRenewImprovement);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
               addr171:
               if(_loc2_ || _loc1_)
               {
                  addr164:
                  §§push(this.component);
               }
               return;
            }
            §§goto(addr154);
         }
         §§goto(addr73);
      }
      
      private function handleOpenTreasury(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         }
      }
      
      private function handleImprovementOver(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ImprovementVo = null;
         var _loc3_:Group = null;
         if(_loc7_ || Boolean(this))
         {
            param1.stopPropagation();
         }
         var _loc5_:* = param1.type;
         if(_loc7_ || Boolean(_loc3_))
         {
            §§push(ImprovementReplacementMiniLayer.OLD_IMPRO_OVER);
            if(!_loc6_)
            {
               if(§§pop() === _loc5_)
               {
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(0);
                     if(_loc6_)
                     {
                        addr101:
                     }
                  }
                  §§goto(addr106);
               }
               else
               {
                  §§push(ImprovementReplacementMiniLayer.NEW_IMPRO_OVER);
               }
            }
            if(§§pop() !== _loc5_)
            {
               §§push(2);
            }
            §§goto(addr106);
         }
         §§push(1);
         if(_loc7_)
         {
            §§goto(addr101);
         }
         addr106:
         switch(§§pop())
         {
            case 0:
               _loc2_ = this._data.improvementVo;
               _loc3_ = (param1.target as ImprovementReplacementMiniLayer).oldImprovementGroup;
               break;
            case 1:
               _loc2_ = this._data.newImprovement;
               _loc3_ = (param1.target as ImprovementReplacementMiniLayer).newImprovementGroup;
         }
         var _loc4_:Point = _loc3_.localToGlobal(new Point());
         _loc4_.x += _loc3_.width / 2;
         if(_loc7_)
         {
            sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
               "cid":_loc2_.config.id,
               "lineId":LINE_ID_0,
               "pt":_loc4_,
               "impro":_loc2_
            },this.getMediatorName());
         }
      }
      
      private function handleImprovementOut(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr29);
         }
         sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         addr29:
      }
      
      private function handleKeepImprovement(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(_loc2_)
            {
               this._reattach = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr39);
         }
         this.handleClose(null);
         addr39:
      }
      
      private function handleRenewImprovement(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            addr63:
            this.handleClose(null);
            §§goto(addr66);
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
         if(_loc2_ || Boolean(this))
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PROLONG_PLAYFIELDITEM_IMPROVEMENT,this._data.improvementVo);
            if(_loc3_ && Boolean(param1))
            {
            }
            addr66:
            return;
         }
         §§goto(addr63);
      }
      
      private function handleReplace(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_EQUIP_PLAYFIELDITEM_IMPROVEMENT,{
                  "bid":this._data.buildingId,
                  "imp":this._data.newImprovement.config.id,
                  "slot":this._data.slotId
               });
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.handleClose(null);
         addr62:
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._reattach);
            if(_loc2_ || _loc3_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
               }
               addr53:
               if(§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     sendNotification(ApplicationNotificationConstants.ATTACH_IMPROVEMENT_TO_CURSOR,this._cursorAttachedImprovementCID);
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
                  sendNotification(ApplicationNotificationConstants.IMPROVEMENT_SLOT_HIGHLIGHT,true);
                  if(_loc2_ || Boolean(param1))
                  {
                     addr101:
                     facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
                  }
               }
               else
               {
                  sendNotification(ApplicationNotificationConstants.IMPROVEMENT_SLOT_HIGHLIGHT,false);
                  if(!_loc3_)
                  {
                     §§goto(addr101);
                  }
               }
            }
            if(!§§pop())
            {
               if(_loc2_)
               {
                  §§pop();
                  if(_loc2_ || Boolean(param1))
                  {
                     §§push(Boolean(param1));
                  }
               }
            }
            §§goto(addr53);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRemove();
            if(!_loc1_)
            {
               this.removeListener();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!_loc2_)
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(ImprovementReplacementMiniLayer.REPLACE_IMPROVEMENT);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop().removeEventListener(§§pop(),this.handleReplace);
                        if(_loc1_ || _loc2_)
                        {
                           §§push(this.component);
                           if(_loc1_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr173);
                  }
                  addr116:
                  §§push(ImprovementReplacementMiniLayer.OLD_IMPRO_OVER);
                  if(!_loc2_)
                  {
                     §§pop().removeEventListener(§§pop(),this.handleImprovementOver);
                     if(_loc1_ || _loc2_)
                     {
                        §§push(this.component);
                        if(_loc1_ || _loc1_)
                        {
                           §§push(ImprovementReplacementMiniLayer.NEW_IMPRO_OVER);
                           if(_loc1_)
                           {
                           }
                           addr187:
                           §§pop().removeEventListener(§§pop(),this.handleOpenTreasury);
                        }
                        addr157:
                        §§push(ImprovementReplacementMiniLayer.IMPRO_OUT);
                        if(_loc1_ || _loc2_)
                        {
                           addr173:
                           §§pop().removeEventListener(§§pop(),this.handleImprovementOut);
                           if(_loc1_ || Boolean(this))
                           {
                           }
                           §§goto(addr190);
                        }
                        §§goto(addr187);
                     }
                     addr190:
                     return;
                  }
                  §§pop().removeEventListener(§§pop(),this.handleImprovementOver);
                  if(!(_loc2_ && _loc1_))
                  {
                     addr153:
                     §§push(this.component);
                     if(_loc1_)
                     {
                        §§goto(addr157);
                     }
                     addr185:
                     §§goto(addr187);
                     §§push(ImprovementReplacementMiniLayer.OPEN_TREASURY);
                  }
               }
               §§goto(addr185);
               §§push(this.component);
            }
            §§push(ImprovementReplacementMiniLayer.RENEW_IMPROVEMENT);
            if(_loc1_ || _loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.handleRenewImprovement);
               if(_loc2_)
               {
               }
               §§goto(addr153);
            }
            §§goto(addr173);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§push(ImprovementReplacementMiniLayer.KEEP_IMPROVEMENT);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().removeEventListener(§§pop(),this.handleKeepImprovement);
               if(_loc1_ || _loc2_)
               {
                  §§push(this.component);
                  if(_loc1_ || _loc1_)
                  {
                  }
                  §§goto(addr157);
               }
               §§goto(addr153);
            }
            §§goto(addr187);
         }
         §§goto(addr116);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PlayerResourceProxy = null;
         var _loc3_:* = param1.getName();
         if(_loc5_)
         {
            §§goto(addr96);
         }
         §§push(0);
         if(_loc4_ && Boolean(_loc3_))
         {
         }
         addr96:
         if(ApplicationNotificationConstants.REALCURRENCY_CHANGED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               if(this._data)
               {
                  if(_loc5_)
                  {
                     _loc2_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        this._data.realCurrency = _loc2_.realCurrency;
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.component.data = this._data;
                        }
                     }
                  }
                  break;
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(param1 is ImprovementReplacementMiniLayerVo)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr58:
               this.component.data = this._data;
            }
            §§goto(addr63);
         }
         this._data = param1 as ImprovementReplacementMiniLayerVo;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr58);
         }
         addr63:
      }
      
      public function get component() : ImprovementReplacementMiniLayer
      {
         return super.viewComponent as ImprovementReplacementMiniLayer;
      }
   }
}

