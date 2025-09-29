package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.UserLevelProxy;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.level.vo.LevelUpVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUserLevelDTO;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.miniLayer.ui.NextLevelMiniLayer;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class LevelPreviewMiniLayerMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "LevelPreviewMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "LevelPreviewMiniLayerMediator";
      }
      
      private var _levelProxy:UserLevelProxy;
      
      public function LevelPreviewMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1,param2);
            if(!_loc3_)
            {
               this._levelProxy = facade.retrieveProxy(UserLevelProxy.NAME) as UserLevelProxy;
               if(_loc4_ || Boolean(param1))
               {
                  this.setLayerData();
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            this.setListener();
         }
      }
      
      private function setLayerData() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:LevelUpVo = null;
         var _loc1_:ConfigUserLevelDTO = this._levelProxy.getConfigByLevelId(this._levelProxy.currentLevelId);
         var _loc2_:ConfigUserLevelDTO = this._levelProxy.getNextFullLevel(_loc1_.id);
         if(!_loc5_)
         {
            addr86:
            addr85:
            addr81:
            addr83:
            if(!_loc2_)
            {
               §§push(this._levelProxy);
            }
            _loc3_ = §§pop().getLevelUpVoById(_loc1_.id,RewardItemComponentVo.SIZE_SMALL);
            addr88:
            if(_loc3_)
            {
               if(_loc4_ || Boolean(_loc1_))
               {
                  this.component.setData(_loc3_);
               }
            }
            §§goto(addr101);
         }
         §§push(this._levelProxy);
         if(_loc4_ || Boolean(_loc1_))
         {
            §§push(_loc2_.id);
            if(_loc4_)
            {
               §§push(RewardItemComponentVo.SIZE_SMALL);
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  §§push(§§pop().getLevelUpVoById(§§pop(),§§pop()));
                  if(!_loc5_)
                  {
                     _loc3_ = §§pop();
                     if(_loc5_)
                     {
                     }
                     addr101:
                     return;
                  }
                  §§goto(addr88);
               }
               §§goto(addr86);
            }
            §§goto(addr85);
         }
         else
         {
            §§goto(addr81);
         }
      }
      
      private function setListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            addr114:
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               §§pop().okButton.addEventListener(MouseEvent.CLICK,this.onButtonClicked);
               if(!(_loc1_ && _loc1_))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     §§pop().addEventListener(Event.CLOSE,this.handleClose);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr117);
                  }
               }
               addr110:
               §§push(this.component);
            }
            §§pop().addEventListener(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this.component_ITEM_OVERHandler);
            §§goto(addr117);
         }
         facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(_loc2_ || _loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(_loc1_ && _loc1_)
                  {
                  }
                  addr117:
                  return;
               }
            }
            §§goto(addr114);
         }
         §§goto(addr110);
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      private function onButtonClicked(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         this.handleClose();
         addr23:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  addr100:
                  if(_loc1_ || _loc1_)
                  {
                     §§push(this.component);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                     }
                  }
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.component_ITEM_OVERHandler);
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr114);
            }
            addr102:
            §§pop().addEventListener(Event.CLOSE,this.handleClose);
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr114);
         }
         §§push(this.component);
         if(_loc1_ || _loc1_)
         {
            §§pop().okButton.removeEventListener(MouseEvent.CLICK,this.onButtonClicked);
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr100);
            }
            addr114:
            super.onRemove();
            return;
         }
         §§goto(addr102);
      }
      
      public function get component() : NextLevelMiniLayer
      {
         return super.viewComponent as NextLevelMiniLayer;
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.cid);
         if(_loc5_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_)
            {
               sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":0,
                  "pt":_loc3_,
                  "type":param1.callerType
               },NAME);
            }
         }
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
   }
}

