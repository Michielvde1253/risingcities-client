package net.bigpoint.cityrama.view.residentialBook
{
   import flash.events.Event;
   import flash.geom.Point;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementCursorProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.improvement.vo.ResidentialImprovementViewVo;
   import net.bigpoint.cityrama.model.ingameStore.IngameStoreTabProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.residentialBook.vo.ImprovementSlotComponentVo;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.ImprovementInventoryItemRenderer;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.events.ImprovementInventoryItemRendererEvent;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.vo.ImprovementInventoryItemRendererVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementInventoryLayerComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialImprovementContentComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialPopup;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ResidentialImprovementContentMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ResidentialImprovementContentMediator";
      
      private static const UI_MEDIATOR_NAME:String;
      
      public static const LINE_ID_1:uint = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ResidentialImprovementContentMediator";
         if(_loc2_)
         {
            UI_MEDIATOR_NAME = UserInterfaceInfoLayerMediator.NAME + NAME;
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr61);
         }
         §§goto(addr58);
      }
      
      public static const LINE_ID_0:uint = 0;
      
      if(_loc2_ || _loc2_)
      {
         addr58:
         LINE_ID_1 = 1;
         §§goto(addr61);
      }
      addr61:
      
      private var _data:ResidentialImprovementViewVo;
      
      private var _component:ResidentialImprovementContentComponent;
      
      private var _iLP:ImprovementLayerProxy;
      
      private var _iCP:ImprovementCursorProxy;
      
      private var _tP:TimerProxy;
      
      private var _fP:FeatureProxy;
      
      private var _indexToSelect:int;
      
      public function ResidentialImprovementContentMediator(param1:String, param2:ResidentialPopup)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            super(param1,param2);
         }
      }
      
      public function init(param1:ResidentialFieldObjectVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!this._component)
            {
               if(!_loc3_)
               {
                  this._component = new ResidentialImprovementContentComponent();
                  if(_loc2_)
                  {
                  }
               }
               addr87:
               this.container.contentGroup.addElement(this.component);
               if(_loc2_)
               {
                  this.addListener();
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr101);
            }
            facade.removeMediator(UI_MEDIATOR_NAME);
            if(_loc2_)
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLineTop,this.component.uiInfolayerAlignmentLineBottom],this,UserInterfaceInfoLayerMediator.DELAY_SMOOTH));
               if(!(_loc3_ && Boolean(this)))
               {
                  this.setImprovementData(param1);
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr101:
               return;
            }
            §§goto(addr87);
         }
         this.checkCurrentSelection();
         §§goto(addr87);
      }
      
      private function checkCurrentSelection() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(_loc3_)
         {
            §§push(this.cursorProxy);
            if(!_loc2_)
            {
               §§push(§§pop().currentSelectedImprovementCid);
               if(!_loc2_)
               {
                  if(§§pop() != -1)
                  {
                     addr49:
                     if(_loc3_)
                     {
                        §§push(this.cursorProxy);
                     }
                     §§push(this.component.inventory);
                     if(!(_loc2_ && _loc3_))
                     {
                        addr121:
                        §§push(§§pop().improvementItemList);
                        if(_loc3_ || _loc3_)
                        {
                           if(§§pop().selectedIndex != this._indexToSelect)
                           {
                              if(!(_loc2_ && Boolean(_loc1_)))
                              {
                                 addr85:
                                 §§push(this._component);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop().inventory);
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§push(§§pop().improvementItemList);
                                       if(_loc3_)
                                       {
                                          §§pop().selectedIndex = this._indexToSelect;
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§push(§§pop().inventory);
                              }
                           }
                        }
                        §§pop().addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleItemListUpdated);
                     }
                     §§goto(addr121);
                     §§push(§§pop().improvementItemList);
                  }
                  return;
               }
               addr35:
               _loc1_ = §§pop();
               if(!_loc2_)
               {
                  this._indexToSelect = this._data.getImprovementIndex(_loc1_,this._component.currentInventorySortFilter);
                  if(!_loc2_)
                  {
                     §§goto(addr49);
                  }
               }
               §§goto(addr85);
            }
            §§push(§§pop().currentSelectedImprovementCid);
            if(!_loc2_)
            {
               §§push(§§pop());
            }
            §§goto(addr35);
         }
         §§goto(addr85);
         §§push(this._component);
      }
      
      private function handleItemListUpdated(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            addr108:
            §§push(this._component);
            if(_loc3_)
            {
               §§push(§§pop().inventory);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().improvementItemList);
                  if(_loc3_)
                  {
                     §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleItemListUpdated);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§goto(addr164);
                     }
                     addr161:
                     this._indexToSelect = NaN;
                     §§goto(addr164);
                  }
                  addr143:
                  §§pop().selectedIndex = this._indexToSelect;
                  addr141:
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr151);
                  }
                  §§goto(addr161);
               }
               addr133:
               §§goto(addr141);
               §§push(§§pop().improvementItemList);
            }
            §§push(§§pop().inventory);
            if(!_loc2_)
            {
               addr111:
               §§push(§§pop().improvementItemList);
               if(_loc3_ || _loc3_)
               {
                  addr119:
                  if(§§pop().selectedIndex != this._indexToSelect)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        §§goto(addr130);
                     }
                     §§goto(addr161);
                  }
                  addr151:
                  this.component.highlightSlots();
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr164);
               }
               §§goto(addr141);
            }
            §§goto(addr133);
         }
         §§push(this._component);
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(§§pop().inventory);
            if(!_loc2_)
            {
               §§push(§§pop().improvementItemList);
               if(!_loc2_)
               {
                  §§push(this._indexToSelect);
                  if(_loc3_ || _loc2_)
                  {
                     §§pop().ensureIndexIsVisible(§§pop());
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this._component);
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                        §§goto(addr130);
                     }
                     addr164:
                     if(!isNaN(this._indexToSelect))
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr130:
                        §§push(this._component.inventory);
                     }
                     return;
                  }
                  §§goto(addr143);
               }
               §§goto(addr119);
            }
            §§goto(addr111);
         }
         §§goto(addr108);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            sendNotification(VirtualTaskNotificationInterest.RESIDENTIALLAYER_IMPROVEMENT_CLOSED);
            if(!_loc1_)
            {
               this.handleDetachItem(null);
               if(!(_loc1_ && _loc1_))
               {
                  this.removeListener();
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               §§goto(addr62);
            }
         }
         super.onRemove();
         addr62:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               §§push(ResidentialImprovementContentComponent.OPEN_FEATURE_SCREEN);
               if(_loc2_ || _loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleOpenFeatureScreen);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                     }
                     addr109:
                     §§push(ImprovementInventoryItemRendererEvent.SELECTION_CHANGED);
                     if(_loc2_ || _loc2_)
                     {
                        addr118:
                        §§pop().addEventListener(§§pop(),this.handleImprovementSelected);
                        if(_loc2_ || _loc1_)
                        {
                           addr128:
                           §§push(this.component);
                           if(!_loc1_)
                           {
                              addr132:
                              §§push(ImprovementSlotComponent.SLOT_CLICKED);
                              if(!_loc1_)
                              {
                                 §§pop().addEventListener(§§pop(),this.handleSlotClicked);
                                 if(!_loc1_)
                                 {
                                    §§push(this.component);
                                    if(!_loc1_)
                                    {
                                       §§push(ImprovementSlotComponent.SLOT_OVER);
                                       if(_loc2_)
                                       {
                                       }
                                       addr192:
                                       §§pop().addEventListener(§§pop(),this.handleInventoryItemOut);
                                       if(_loc2_ || _loc2_)
                                       {
                                       }
                                    }
                                 }
                                 addr167:
                                 §§push(this.component);
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    addr176:
                                    §§push(ImprovementInventoryItemRendererEvent.ITEM_OUT);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr192);
                                    }
                                 }
                                 addr204:
                                 §§push(ImprovementInventoryItemRendererEvent.ITEM_OVER);
                              }
                              §§pop().addEventListener(§§pop(),this.handleSlotOver);
                              if(!_loc1_)
                              {
                                 §§push(this.component);
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr176);
                              }
                           }
                           §§push(ImprovementSlotComponent.SLOT_OUT);
                           if(_loc1_)
                           {
                           }
                           §§goto(addr192);
                        }
                        §§goto(addr209);
                     }
                     §§pop().addEventListener(§§pop(),this.handleInventoryItemOver);
                     §§goto(addr209);
                  }
                  §§goto(addr204);
                  §§push(this.component);
               }
               §§pop().addEventListener(§§pop(),this.handleSlotOut);
               if(!_loc1_)
               {
                  §§goto(addr167);
               }
               addr209:
               return;
            }
            §§push(ResidentialImprovementContentComponent.OPEN_IMPROVEMENT_STORE);
            if(!(_loc1_ && _loc2_))
            {
               §§pop().addEventListener(§§pop(),this.handleOpenStore);
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§push(ImprovementInventoryItemRenderer.GET_MORE_EVENT);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr176);
               }
               §§goto(addr128);
            }
            §§pop().addEventListener(§§pop(),this.handleOpenStore);
            if(_loc2_ || Boolean(this))
            {
               §§push(this.component);
               if(_loc2_)
               {
                  §§push(ImprovementInventoryLayerComponent.DESELECT_ALL);
                  if(_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleDetachItem);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr192);
               }
               §§goto(addr132);
            }
         }
         §§push(this.component);
         if(_loc2_)
         {
            §§goto(addr109);
         }
         §§goto(addr128);
      }
      
      private function handleInventoryItemOver(param1:ImprovementInventoryItemRendererEvent) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:SimpleTextUiInfolayerContentVo = null;
         §§push(param1.selectedConfigID);
         if(!_loc8_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!(_loc8_ && Boolean(this)))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc7_ || Boolean(param1))
            {
               §§push(!isNaN(_loc2_));
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(_loc7_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(_loc7_ || _loc2_)
                        {
                           §§pop();
                           if(_loc7_ || Boolean(param1))
                           {
                           }
                        }
                     }
                     addr118:
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
                              "cid":_loc2_,
                              "lineId":LINE_ID_1,
                              "pt":_loc3_,
                              "impro":param1.improvementVo
                           },this.getMediatorName());
                           if(_loc8_ && _loc2_)
                           {
                              addr161:
                              if(!param1.improvementVo)
                              {
                                 if(_loc7_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr218);
                        }
                        addr186:
                        §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.shoplink.text"));
                        if(_loc7_)
                        {
                           addr199:
                           §§push(§§pop());
                        }
                        _loc5_ = §§pop();
                     }
                     else
                     {
                        §§push(_loc2_ == ImprovementInventoryItemRendererVo.GET_MORE_CONFIG_ID_DUMMY);
                        if(_loc7_)
                        {
                           §§push(§§pop());
                        }
                     }
                     addr164:
                     §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.shoplink.header.capital"));
                     if(_loc7_ || _loc2_)
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                           _loc4_ = §§pop();
                           if(_loc7_ || Boolean(param1))
                           {
                              §§goto(addr186);
                           }
                        }
                        §§goto(addr199);
                     }
                     §§goto(addr186);
                  }
                  if(§§pop())
                  {
                     if(_loc7_)
                     {
                     }
                  }
                  §§goto(addr161);
               }
               §§pop();
               if(_loc7_)
               {
                  §§goto(addr161);
               }
               §§goto(addr164);
            }
            _loc6_ = new SimpleTextUiInfolayerContentVo(LINE_ID_1,_loc3_,_loc5_,_loc4_);
            if(_loc7_)
            {
               sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc6_,this.getMediatorName());
            }
            addr218:
            return;
         }
         §§push(param1.improvementVo);
         if(!(_loc8_ && Boolean(this)))
         {
            §§push(§§pop());
            if(!(_loc8_ && _loc2_))
            {
               §§goto(addr118);
            }
         }
         §§goto(addr161);
      }
      
      private function handleInventoryItemOut(param1:ImprovementInventoryItemRendererEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function handleSlotClicked(param1:Event) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc3_:ImprovementVo = null;
         var _loc4_:ImprovementSlotComponentVo = null;
         var _loc5_:ImprovementSlotComponentVo = null;
         if(!_loc8_)
         {
            param1.stopPropagation();
         }
         var _loc2_:ImprovementSlotComponent = param1.target as ImprovementSlotComponent;
         if(!_loc8_)
         {
            if(_loc2_)
            {
               if(_loc9_)
               {
                  if(this.cursorProxy.currentSelectedImprovementCid == -1)
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        §§push(_loc2_.currentSlotState);
                        if(_loc9_ || Boolean(param1))
                        {
                           §§push(ImprovementSlotComponent.STATE_SLOT_ACTIVE);
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    sendNotification(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_INFO,{
                                       "buildingId":this._data.residentialVo.buildingDTO.id,
                                       "slotId":_loc2_.data.configSlot.id,
                                       "impro":_loc2_.data.improvementVo
                                    });
                                    if(_loc8_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_.currentSlotState);
                              }
                              addr127:
                           }
                           addr99:
                           if(§§pop() == §§pop())
                           {
                              if(_loc9_ || Boolean(_loc3_))
                              {
                              }
                           }
                           §§goto(addr127);
                        }
                        §§goto(addr99);
                        §§push(ImprovementSlotComponent.STATE_SLOT_EXPIRED);
                     }
                  }
                  else
                  {
                     _loc3_ = this._data.getImprovementByConfigId(this.cursorProxy.currentSelectedImprovementCid);
                     if(!_loc8_)
                     {
                        §§push(_loc2_.currentSlotState);
                        if(_loc9_)
                        {
                           §§push(ImprovementSlotComponent.STATE_SLOT_PREVIEW);
                           if(_loc9_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    sendNotification(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_EQUIP,{
                                       "buildingId":this._data.residentialVo.buildingDTO.id,
                                       "slotId":_loc2_.data.configSlot.id,
                                       "impro":_loc3_
                                    });
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       addr273:
                                       §§push(_loc2_.currentSlotState);
                                    }
                                    else
                                    {
                                       addr244:
                                       sendNotification(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_REPLACE_EXPIRED,{
                                          "buildingId":this._data.residentialVo.buildingDTO.id,
                                          "slotId":_loc2_.data.configSlot.id,
                                          "impro":_loc2_.data.improvementVo,
                                          "newImpro":_loc3_
                                       });
                                       if(!(_loc8_ && Boolean(param1)))
                                       {
                                          §§goto(addr273);
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_.currentSlotState);
                                 if(_loc9_)
                                 {
                                    §§push(ImprovementSlotComponent.STATE_SLOT_ACTIVE);
                                    if(_loc9_)
                                    {
                                    }
                                    addr277:
                                    if(§§pop() == §§pop())
                                    {
                                    }
                                 }
                              }
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc9_ || Boolean(param1))
                              {
                                 sendNotification(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_REPLACE,{
                                    "buildingId":this._data.residentialVo.buildingDTO.id,
                                    "slotId":_loc2_.data.configSlot.id,
                                    "impro":_loc2_.data.improvementVo,
                                    "newImpro":_loc3_
                                 });
                                 if(_loc8_)
                                 {
                                    §§goto(addr244);
                                 }
                              }
                              §§goto(addr273);
                           }
                           else
                           {
                              §§push(_loc2_.currentSlotState);
                              if(_loc9_)
                              {
                                 §§push(ImprovementSlotComponent.STATE_SLOT_EXPIRED);
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          §§goto(addr244);
                                       }
                                    }
                                    §§goto(addr273);
                                 }
                                 §§goto(addr277);
                              }
                           }
                        }
                        §§goto(addr277);
                        §§push(ImprovementSlotComponent.STATE_SLOT_PREVIEW);
                     }
                     for each(_loc5_ in this._data.slotData)
                     {
                        if(_loc5_.configSlot.id == _loc2_.data.configSlot.id)
                        {
                           _loc4_ = _loc5_;
                           _loc4_.currentTime = this.timerProxy.currentTimeStamp;
                           break;
                        }
                     }
                     if(!_loc8_)
                     {
                        _loc2_.data = _loc4_;
                     }
                  }
               }
            }
            return;
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_EXPIRED,{
            "buildingId":this._data.residentialVo.buildingDTO.id,
            "slotId":_loc2_.data.configSlot.id,
            "impro":_loc2_.data.improvementVo
         });
         §§goto(addr127);
      }
      
      private function handleSlotOver(param1:Event) : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:ImprovementSlotComponent = null;
         var _loc3_:ImprovementVo = null;
         var _loc4_:Point = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc7_:ImprovementSlotComponentVo = null;
         var _loc8_:* = NaN;
         var _loc9_:SimpleTextUiInfolayerContentVo = null;
         if(_loc11_ || Boolean(this))
         {
            param1.stopPropagation();
         }
         _loc2_ = param1.target as ImprovementSlotComponent;
         if(_loc11_ || Boolean(param1))
         {
            if(_loc2_)
            {
               if(_loc12_)
               {
               }
               addr69:
               if(_loc2_.data.currentState == ImprovementSlotComponent.STATE_SLOT_FREE)
               {
                  addr75:
                  _loc3_ = this._data.getImprovementByConfigId(this.cursorProxy.currentSelectedImprovementCid);
                  _loc7_ = new ImprovementSlotComponentVo();
                  _loc7_.configSlot = _loc2_.data.configSlot;
                  if(_loc11_ || Boolean(param1))
                  {
                     _loc7_.currentState = ImprovementSlotComponent.STATE_SLOT_PREVIEW;
                     if(!_loc12_)
                     {
                        _loc7_.improvementVo = _loc3_;
                        if(!(_loc12_ && Boolean(_loc3_)))
                        {
                           _loc2_.data = _loc7_;
                        }
                     }
                  }
               }
               addr118:
               _loc4_ = _loc2_.localToGlobal(new Point());
               _loc4_.x += _loc2_.width / 2;
               if(!_loc12_)
               {
                  §§push("");
                  if(!(_loc12_ && Boolean(_loc3_)))
                  {
                     _loc5_ = §§pop();
                     if(_loc11_)
                     {
                     }
                     §§push(_loc2_.currentSlotState);
                     if(!_loc12_)
                     {
                        loop0:
                        while(true)
                        {
                           var _loc10_:* = §§pop();
                           if(!_loc12_)
                           {
                              §§push(ImprovementSlotComponent.STATE_SLOT_ACTIVE);
                              if(!_loc12_)
                              {
                                 §§push(_loc10_);
                                 if(_loc11_ || Boolean(_loc3_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc12_)
                                       {
                                          §§push(0);
                                          if(_loc11_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr483:
                                          §§push(3);
                                          if(!_loc11_)
                                          {
                                             addr499:
                                          }
                                       }
                                       addr486:
                                    }
                                    else
                                    {
                                       §§push(ImprovementSlotComponent.STATE_SLOT_EXPIRED);
                                       if(_loc12_ && Boolean(param1))
                                       {
                                       }
                                       addr490:
                                       if(§§pop() === _loc10_)
                                       {
                                          addr491:
                                          §§push(4);
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr499);
                                          }
                                       }
                                       else
                                       {
                                          §§push(5);
                                       }
                                    }
                                    addr504:
                                    switch(§§pop())
                                    {
                                       case 0:
                                       case 1:
                                          §§push(_loc2_.data);
                                          if(!_loc12_)
                                          {
                                             §§push(§§pop().improvementVo);
                                             if(!(_loc12_ && Boolean(_loc2_)))
                                             {
                                                §§push(§§pop().config.id);
                                                if(!_loc12_)
                                                {
                                                   §§push(§§pop());
                                                }
                                                _loc8_ = §§pop();
                                                if(_loc11_)
                                                {
                                                   §§push(!isNaN(_loc8_));
                                                   if(_loc11_ || Boolean(_loc2_))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc11_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc11_ || Boolean(this))
                                                            {
                                                               §§pop();
                                                               addr547:
                                                               if(!(_loc12_ && Boolean(param1)))
                                                               {
                                                                  §§push(_loc2_.data);
                                                               }
                                                               §§push(_loc6_ == "");
                                                               if(!(_loc12_ && Boolean(_loc2_)))
                                                               {
                                                                  addr557:
                                                                  §§push(!§§pop());
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  addr566:
                                                                  _loc9_ = new SimpleTextUiInfolayerContentVo(LINE_ID_0,_loc4_,_loc6_,_loc5_);
                                                                  if(_loc11_ || Boolean(_loc3_))
                                                                  {
                                                                     sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc9_,this.getMediatorName());
                                                                  }
                                                               }
                                                               break loop0;
                                                            }
                                                            addr544:
                                                            §§pop();
                                                            if(_loc11_)
                                                            {
                                                               §§goto(addr547);
                                                            }
                                                            §§goto(addr566);
                                                         }
                                                         addr211:
                                                         if(§§pop())
                                                         {
                                                            if(_loc11_ || Boolean(param1))
                                                            {
                                                               sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
                                                                  "cid":_loc8_,
                                                                  "lineId":LINE_ID_0,
                                                                  "pt":_loc4_,
                                                                  "impro":_loc2_.data.improvementVo
                                                               },this.getMediatorName());
                                                               if(_loc11_)
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr324:
                                                               §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotfree.improvatcursor.text",[ImprovementLayerProxy.improvementName(_loc3_.config)]));
                                                               if(_loc11_)
                                                               {
                                                                  addr335:
                                                                  §§push(§§pop());
                                                                  if(_loc11_ || Boolean(param1))
                                                                  {
                                                                     addr343:
                                                                     _loc6_ = §§pop();
                                                                     if(_loc11_)
                                                                     {
                                                                        addr346:
                                                                        break;
                                                                     }
                                                                     addr391:
                                                                     break;
                                                                  }
                                                                  continue;
                                                               }
                                                               §§goto(addr547);
                                                            }
                                                         }
                                                         break;
                                                      }
                                                      addr541:
                                                      if(§§pop())
                                                      {
                                                         if(!_loc12_)
                                                         {
                                                            §§goto(addr544);
                                                         }
                                                         §§goto(addr557);
                                                      }
                                                      §§goto(addr547);
                                                   }
                                                   addr532:
                                                   §§push(!§§pop());
                                                   if(_loc11_ || Boolean(this))
                                                   {
                                                      §§goto(addr541);
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr547);
                                                }
                                                else
                                                {
                                                   addr267:
                                                   §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotfree.text"));
                                                   if(_loc11_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc12_ && Boolean(_loc2_))
                                                      {
                                                         §§goto(addr343);
                                                      }
                                                      §§goto(addr391);
                                                   }
                                                   _loc6_ = §§pop();
                                                   if(!(_loc11_ || Boolean(param1)))
                                                   {
                                                      addr370:
                                                      §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotlocked.text",[_loc2_.data.unlockLevel]));
                                                      if(_loc11_)
                                                      {
                                                         addr380:
                                                         §§push(§§pop());
                                                         if(!_loc12_)
                                                         {
                                                            _loc6_ = §§pop();
                                                            if(!(_loc12_ && Boolean(param1)))
                                                            {
                                                               §§goto(addr391);
                                                            }
                                                            break;
                                                         }
                                                         §§goto(addr547);
                                                      }
                                                   }
                                                }
                                                break;
                                             }
                                             addr203:
                                             §§push(§§pop());
                                             if(_loc11_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr211);
                                             }
                                             §§goto(addr547);
                                          }
                                          §§goto(addr203);
                                          §§push(§§pop().improvementVo);
                                       case 2:
                                          §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotfree.header.capital"));
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                             if(!(_loc12_ && Boolean(_loc3_)))
                                             {
                                                _loc5_ = §§pop();
                                                if(!(_loc12_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr267);
                                                }
                                                §§goto(addr346);
                                             }
                                             §§goto(addr267);
                                          }
                                          else
                                          {
                                             addr321:
                                             _loc5_ = §§pop();
                                             if(_loc11_)
                                             {
                                                §§goto(addr324);
                                             }
                                          }
                                          §§goto(addr566);
                                       case 3:
                                          if(_loc3_)
                                          {
                                             if(!_loc12_)
                                             {
                                                §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotfree.improvatcursor.header.capital"));
                                                if(_loc11_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc11_ || Boolean(_loc2_))
                                                   {
                                                      §§goto(addr321);
                                                   }
                                                }
                                                §§goto(addr335);
                                             }
                                             §§goto(addr566);
                                          }
                                          §§goto(addr346);
                                       case 4:
                                          §§push(LocaUtils.getString("rcl.guiinfolayer.improvements","rcl.guiinfolayer.improvements.simpletext.slotlocked.header.capital"));
                                          if(_loc11_)
                                          {
                                             §§push(§§pop());
                                             if(_loc12_ && Boolean(_loc2_))
                                             {
                                                continue;
                                             }
                                             _loc5_ = §§pop();
                                             if(_loc11_ || Boolean(this))
                                             {
                                                §§goto(addr370);
                                             }
                                             §§goto(addr566);
                                          }
                                          §§goto(addr380);
                                    }
                                    §§push(_loc5_);
                                    if(_loc12_ && Boolean(_loc3_))
                                    {
                                    }
                                    §§goto(addr547);
                                 }
                                 addr437:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc12_)
                                    {
                                       §§push(1);
                                       if(_loc11_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr483);
                                    }
                                    §§goto(addr486);
                                 }
                                 else
                                 {
                                    §§push(ImprovementSlotComponent.STATE_SLOT_FREE);
                                    if(_loc11_)
                                    {
                                       §§push(_loc10_);
                                       if(!_loc12_)
                                       {
                                          addr451:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc12_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§push(ImprovementSlotComponent.STATE_SLOT_PREVIEW);
                                             if(!(_loc12_ && Boolean(_loc2_)))
                                             {
                                                §§push(_loc10_);
                                                if(!(_loc12_ && Boolean(this)))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!(_loc12_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr483);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ImprovementSlotComponent.STATE_SLOT_LOCKED);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr491);
                                       }
                                    }
                                    §§goto(addr490);
                                 }
                              }
                              §§push(_loc10_);
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 §§goto(addr437);
                              }
                              §§goto(addr451);
                           }
                           §§push(2);
                           if(!_loc11_)
                           {
                              §§goto(addr486);
                           }
                           §§goto(addr504);
                        }
                     }
                     §§push("");
                     if(!_loc12_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc11_ || Boolean(this))
                        {
                           §§goto(addr532);
                        }
                        §§goto(addr557);
                     }
                     §§goto(addr547);
                     addr148:
                  }
                  addr147:
                  _loc6_ = §§pop();
                  §§goto(addr148);
               }
               §§goto(addr147);
               §§push("");
            }
            return;
         }
         if(this.cursorProxy.currentSelectedImprovementCid != -1)
         {
            if(_loc11_)
            {
               §§goto(addr69);
            }
            §§goto(addr75);
         }
         §§goto(addr118);
      }
      
      private function handleSlotOut(param1:Event) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:ImprovementSlotComponentVo = null;
         var _loc4_:ImprovementSlotComponentVo = null;
         if(!_loc7_)
         {
            param1.stopPropagation();
         }
         var _loc2_:ImprovementSlotComponent = param1.target as ImprovementSlotComponent;
         if(!(_loc7_ && Boolean(this)))
         {
            if(_loc2_)
            {
               if(_loc7_ && Boolean(this))
               {
               }
               addr70:
               for each(_loc4_ in this._data.slotData)
               {
                  if(_loc4_.configSlot.id == _loc2_.data.configSlot.id)
                  {
                     _loc3_ = _loc4_;
                     if(_loc8_)
                     {
                        _loc4_.currentTime = this.timerProxy.currentTimeStamp;
                     }
                     break;
                  }
               }
               if(!_loc7_)
               {
                  _loc2_.data = _loc3_;
               }
               sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
            }
            return;
         }
         if(this.cursorProxy.currentSelectedImprovementCid != -1)
         {
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               if(_loc2_.currentSlotState == ImprovementSlotComponent.STATE_SLOT_PREVIEW)
               {
               }
            }
         }
         §§goto(addr70);
      }
      
      private function handleImprovementSelected(param1:ImprovementInventoryItemRendererEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr31);
         }
         sendNotification(ApplicationNotificationConstants.ATTACH_IMPROVEMENT_TO_CURSOR,param1.selectedConfigID);
         addr31:
      }
      
      private function handleDetachItem(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         param1.stopPropagation();
         if(_loc3_ || _loc2_)
         {
            §§goto(addr46);
         }
         addr46:
         sendNotification(ApplicationNotificationConstants.DETACH_IMPROVEMENT_FROM_CURSOR);
      }
      
      private function handleOpenFeatureScreen(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc2_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = new Object();
         if(!_loc3_)
         {
            _loc2_.quest = false;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr59);
         }
         _loc2_.feature = QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_EFFECTS;
         if(!_loc3_)
         {
            §§goto(addr59);
         }
         addr59:
         sendNotification(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN,_loc2_);
      }
      
      private function handleOpenStore(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr39);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_INGAME_STORE_POPUP,{"index":IngameStoreTabProxy.IMPROVEMENT_TAB_INDEX});
         addr39:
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
               §§push(ResidentialImprovementContentComponent.OPEN_FEATURE_SCREEN);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().removeEventListener(§§pop(),this.handleOpenFeatureScreen);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(this.component);
                     if(_loc1_ || _loc1_)
                     {
                        addr245:
                        §§push(ResidentialImprovementContentComponent.OPEN_IMPROVEMENT_STORE);
                        if(!_loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.handleOpenStore);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(this.component);
                              if(_loc1_)
                              {
                              }
                              addr174:
                              §§push(ImprovementSlotComponent.SLOT_OVER);
                              if(_loc1_)
                              {
                                 §§pop().removeEventListener(§§pop(),this.handleSlotOver);
                                 if(_loc1_)
                                 {
                                    addr215:
                                    §§push(this.component);
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       addr192:
                                       §§push(ImprovementSlotComponent.SLOT_OUT);
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          addr201:
                                          §§pop().removeEventListener(§§pop(),this.handleSlotOut);
                                          if(_loc1_ || _loc1_)
                                          {
                                             §§push(this.component);
                                             if(_loc2_)
                                             {
                                             }
                                             addr243:
                                             §§push(ImprovementInventoryItemRendererEvent.ITEM_OVER);
                                          }
                                       }
                                    }
                                    §§push(ImprovementInventoryItemRendererEvent.ITEM_OUT);
                                    if(_loc1_ || _loc2_)
                                    {
                                       §§pop().removeEventListener(§§pop(),this.handleInventoryItemOut);
                                       if(_loc1_ || _loc2_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           addr241:
                           §§goto(addr243);
                           §§push(this.component);
                        }
                        §§pop().removeEventListener(§§pop(),this.handleInventoryItemOver);
                     }
                     §§push(ImprovementInventoryItemRenderer.GET_MORE_EVENT);
                     if(_loc1_ || _loc2_)
                     {
                     }
                     §§goto(addr201);
                  }
                  addr112:
                  §§push(this.component);
                  if(_loc1_ || _loc2_)
                  {
                  }
                  §§goto(addr174);
               }
               §§pop().removeEventListener(§§pop(),this.handleOpenStore);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(ImprovementInventoryLayerComponent.DESELECT_ALL);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop().removeEventListener(§§pop(),this.handleDetachItem);
                        if(_loc1_ || _loc1_)
                        {
                           §§goto(addr112);
                        }
                        §§goto(addr241);
                     }
                     §§goto(addr245);
                  }
                  §§goto(addr215);
               }
               addr170:
               §§push(this.component);
               if(_loc1_)
               {
                  §§goto(addr174);
               }
               §§goto(addr192);
            }
            §§push(ImprovementInventoryItemRendererEvent.SELECTION_CHANGED);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().removeEventListener(§§pop(),this.handleImprovementSelected);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(ImprovementSlotComponent.SLOT_CLICKED);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop().removeEventListener(§§pop(),this.handleSlotClicked);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§goto(addr170);
                        }
                     }
                     §§goto(addr201);
                  }
                  §§goto(addr243);
               }
            }
            §§goto(addr245);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.IMPROVEMENT_EQUIPPED,ApplicationNotificationConstants.IMPROVEMENT_DELETED,ApplicationNotificationConstants.IMPROVEMENT_UPDATED,ApplicationNotificationConstants.INVENTORY_IMPROVEMENTS_CHANGED,ApplicationNotificationConstants.IMPROVEMENT_SLOT_HIGHLIGHT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:Boolean = false;
         var _loc3_:* = param1.getName();
         if(_loc5_ || Boolean(this))
         {
            §§push(ApplicationNotificationConstants.IMPROVEMENT_DELETED);
            if(!_loc4_)
            {
               §§push(_loc3_);
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_)
                     {
                     }
                     §§goto(addr220);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.IMPROVEMENT_EQUIPPED);
                     if(_loc5_)
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 §§push(1);
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr199:
                                 §§push(3);
                                 if(_loc4_ && Boolean(param1))
                                 {
                                    addr215:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.IMPROVEMENT_UPDATED);
                              if(_loc5_ || Boolean(this))
                              {
                              }
                              addr210:
                              §§push(_loc3_);
                           }
                           §§goto(addr220);
                        }
                        addr211:
                        if(§§pop() !== §§pop())
                        {
                           §§push(5);
                        }
                        §§goto(addr220);
                     }
                  }
                  addr212:
                  §§push(4);
                  if(_loc5_)
                  {
                     §§goto(addr215);
                  }
                  §§goto(addr220);
               }
               addr189:
               if(§§pop() === §§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr199);
                  }
                  §§goto(addr220);
               }
               else
               {
                  §§goto(addr210);
                  §§push(ApplicationNotificationConstants.IMPROVEMENT_SLOT_HIGHLIGHT);
               }
               §§goto(addr212);
            }
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc5_)
                  {
                     §§push(2);
                     if(_loc4_ && _loc2_)
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr199);
                  }
                  §§goto(addr215);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INVENTORY_IMPROVEMENTS_CHANGED);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(_loc3_);
                     if(_loc4_ && _loc2_)
                     {
                     }
                     §§goto(addr211);
                  }
                  §§goto(addr210);
               }
            }
            §§goto(addr189);
         }
         §§push(0);
         if(_loc4_)
         {
            §§goto(addr215);
         }
         addr220:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
            case 3:
               sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(false);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§pop().highlightSlots(§§pop());
                        if(!_loc4_)
                        {
                           this.setImprovementData(this._data.residentialVo);
                           if(_loc4_ && Boolean(_loc3_))
                           {
                           }
                           addr65:
                           break;
                        }
                        addr84:
                        break;
                     }
                     addr76:
                     §§pop().highlightSlots(§§pop());
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§goto(addr84);
                     }
                     break;
                  }
                  addr75:
                  §§goto(addr76);
                  §§push(_loc2_);
               }
               this.checkCurrentSelection();
               if(!_loc4_)
               {
                  §§goto(addr65);
               }
               else
               {
                  addr73:
                  §§goto(addr75);
                  §§push(this.component);
               }
               break;
            case 4:
               _loc2_ = Boolean(param1.getBody());
               if(!_loc4_)
               {
                  §§goto(addr73);
               }
         }
      }
      
      private function setImprovementData(param1:ResidentialFieldObjectVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._data = this.layerProxy.getResidentialImprovementViewVo(param1);
            if(_loc2_)
            {
            }
            §§goto(addr50);
         }
         this.component.data = this._data;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr50);
         }
         addr50:
         if(!this.featureProxy.improvementFeatureUnlocked)
         {
            if(!(_loc2_ && _loc3_))
            {
               this._component.locked(this.featureProxy.improvementFeatureUnlockLevel);
            }
         }
      }
      
      private function get container() : ResidentialPopup
      {
         return super.viewComponent as ResidentialPopup;
      }
      
      public function get component() : ResidentialImprovementContentComponent
      {
         return this._component;
      }
      
      private function get layerProxy() : ImprovementLayerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._iLP);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr61:
               §§push(this._iLP);
            }
            return §§pop();
         }
         this._iLP = facade.retrieveProxy(ImprovementLayerProxy.NAME) as ImprovementLayerProxy;
         §§goto(addr61);
      }
      
      private function get cursorProxy() : ImprovementCursorProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._iCP);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._iCP);
            }
            return §§pop();
         }
         this._iCP = facade.retrieveProxy(ImprovementCursorProxy.NAME) as ImprovementCursorProxy;
         §§goto(addr43);
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._tP);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr38:
               §§push(this._tP);
            }
            return §§pop();
         }
         this._tP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§goto(addr38);
      }
      
      private function get featureProxy() : FeatureProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this._fP);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._fP = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._fP;
         return §§pop();
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            sendNotification(VirtualTaskNotificationInterest.RESIDENTIALLAYER_IMPROVEMENT_OPENED);
         }
      }
   }
}

