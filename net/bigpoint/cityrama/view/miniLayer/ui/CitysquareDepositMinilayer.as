package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.collections.ArrayList;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeStepDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.miniLayer.components.CitySquareDepositItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.CitySquareDepositSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.List;
   
   use namespace mx_internal;
   
   public class CitysquareDepositMinilayer extends MiniLayerWindow implements IBindingClient
   {
      public static const DEPOSIT_CLICKED:String = "DEPOSIT_CLICKED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         DEPOSIT_CLICKED = "DEPOSIT_CLICKED";
         if(!(_loc1_ && CitysquareDepositMinilayer))
         {
            _skinParts = {
               "moveArea":false,
               "sparkle":false,
               "closeButton":false,
               "controlBarGroup":false,
               "attentionSign":false,
               "contentGroup":false,
               "titleDisplay":false
            };
         }
      }
      
      private var _371311760depositButton:MultistateButton;
      
      private var _1798747784depositFlavorLabel:LocaLabel;
      
      private var _1177280081itemList:List;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      private var _valueInvalidated:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CitysquareDepositMinilayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(!(_loc4_ && Boolean(this)))
            {
               §§pop().§§slot[3] = §§pop();
               addr158:
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(null);
                  }
               }
               §§push(§§newactivation());
               if(_loc4_ && Boolean(this))
               {
               }
               addr283:
               §§pop().§§slot[4] = 0;
               loop0:
               while(true)
               {
                  §§push(§§newactivation());
                  loop1:
                  while(true)
                  {
                     §§push(§§pop().§§slot[4]);
                     loop2:
                     while(true)
                     {
                        §§push(§§newactivation());
                        while(§§pop() < §§pop().§§slot[1].length)
                        {
                           Binding(bindings[i]).execute();
                           if(!_loc3_)
                           {
                              break;
                           }
                           §§push(§§newactivation());
                           if(!(_loc4_ && _loc2_))
                           {
                              §§push(§§pop().§§slot[4]);
                              if(_loc3_)
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(_loc4_)
                                 {
                                    continue loop2;
                                 }
                              }
                              §§push(§§newactivation());
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc4_ && _loc3_)
                                 {
                                    break;
                                 }
                                 continue loop0;
                              }
                              continue;
                           }
                           continue loop1;
                        }
                        return;
                     }
                  }
               }
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc4_)
                        {
                           super();
                           if(_loc3_)
                           {
                              mx_internal::_document = this;
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop().§§slot[1] = this._CitysquareDepositMinilayer_bindingsSetup();
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       §§goto(addr283);
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§pop().§§slot[3] = this;
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr158);
                        }
                        if(_watcherSetupUtil == null)
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§newactivation());
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_CitysquareDepositMinilayerWatcherSetupUtil");
                                 if(_loc3_)
                                 {
                                    §§goto(addr158);
                                 }
                                 addr255:
                                 this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitysquareDepositMinilayer_Array1_c);
                                 if(!_loc4_)
                                 {
                                    this.addEventListener("creationComplete",this.___CitysquareDepositMinilayer_MiniLayerWindow1_creationComplete);
                                    if(_loc4_ && _loc2_)
                                    {
                                    }
                                    addr282:
                                    §§push(§§newactivation());
                                 }
                                 this.addEventListener("removedFromStage",this.___CitysquareDepositMinilayer_MiniLayerWindow1_removedFromStage);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr282);
                                 }
                              }
                           }
                           §§goto(addr158);
                        }
                     }
                     addr245:
                     this.showAttentionSign = false;
                     if(_loc4_ && _loc1_)
                     {
                     }
                     §§goto(addr255);
                  }
                  addr201:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!_loc4_)
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr282);
                  }
                  §§goto(addr245);
               }
               addr190:
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return CitysquareDepositMinilayer[param1];
               },bindings,watchers);
               if(!_loc4_)
               {
                  §§goto(addr201);
               }
               §§goto(addr282);
            }
            this.width = 540;
            if(_loc3_)
            {
               this.height = 313;
               if(_loc3_)
               {
                  §§goto(addr245);
               }
               §§goto(addr255);
            }
            §§goto(addr158);
         }
         §§pop().§§slot[5]["init"](null);
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr190);
         }
         §§goto(addr255);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            CitysquareDepositMinilayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         addr41:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function handleRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.itemList.removeEventListener(CitySquareDepositSkin.LOCKED,this.onListLock);
            if(!_loc3_)
            {
               this.itemList.removeEventListener(CitySquareDepositSkin.UNLOCKED,this.onListUnLock);
               if(_loc2_)
               {
                  this.itemList.removeEventListener(CitySquareDepositItemRenderer.VALUE_CHANGED,this.onValueChanged);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr63);
               }
            }
         }
         this.itemList.removeEventListener(CitySquareDepositItemRenderer.KEY_ENTER,this.onEnterKey);
         addr63:
      }
      
      private function onEnterKey(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.depositButton.enabled)
            {
               if(_loc2_)
               {
                  dispatchEvent(new Event(DEPOSIT_CLICKED,true,true));
               }
            }
         }
      }
      
      private function handleEventButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(DEPOSIT_CLICKED,true,true));
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            title = LocaUtils.getString("rcl.citysquare.popup.mini.deposit","rcl.citysquare.popup.mini.deposit.header");
            if(_loc2_ || _loc2_)
            {
               this.depositFlavorLabel.text = LocaUtils.getString("rcl.citysquare.popup.mini.deposit","rcl.citysquare.popup.mini.deposit.flavour");
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.depositButton);
                  if(_loc2_ || Boolean(param1))
                  {
                     §§pop().label = LocaUtils.getString("rcl.citysquare.popup.mini.deposit","rcl.citysquare.popup.mini.deposit.button.deposit");
                     if(_loc2_)
                     {
                     }
                     addr140:
                     this.itemList.addEventListener(CitySquareDepositItemRenderer.KEY_ENTER,this.onEnterKey);
                     if(!_loc3_)
                     {
                        this._valueInvalidated = true;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr156);
                     }
                  }
                  addr81:
                  §§pop().skin.setCurrentState("up");
                  if(_loc2_ || _loc2_)
                  {
                     this.itemList.addEventListener(CitySquareDepositSkin.LOCKED,this.onListLock);
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr156);
               }
               this.itemList.addEventListener(CitySquareDepositSkin.UNLOCKED,this.onListUnLock);
               if(_loc2_ || Boolean(this))
               {
                  addr119:
                  this.itemList.addEventListener(CitySquareDepositItemRenderer.VALUE_CHANGED,this.onValueChanged);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr140);
                  }
               }
               §§goto(addr156);
            }
            invalidateProperties();
            addr156:
            return;
         }
         §§push(this.depositButton);
         if(_loc2_)
         {
            §§pop().skin.setCurrentState("down");
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.depositButton);
            }
            §§goto(addr119);
         }
         §§goto(addr81);
      }
      
      private function onValueChanged(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._valueInvalidated = true;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr28);
         }
         invalidateProperties();
         addr28:
      }
      
      private function onListLock(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.depositButton.mouseEnabled = false;
         }
      }
      
      private function onListUnLock(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.depositButton.mouseEnabled = true;
            if(!_loc2_)
            {
               this.onValueChanged();
            }
         }
      }
      
      public function set data(param1:CitySquareDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(_loc2_ || Boolean(this))
            {
               this._dataIsDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr39);
         }
         invalidateProperties();
         addr39:
      }
      
      override protected function commitProperties() : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc1_:ArrayList = null;
         var _loc2_:EventChallengeDetailViewVo = null;
         var _loc3_:EventChallengeStepDetailViewVo = null;
         var _loc4_:int = 0;
         var _loc5_:CitySquareDepositItemRenderer = null;
         var _loc6_:* = false;
         var _loc7_:* = false;
         var _loc8_:* = false;
         var _loc9_:* = false;
         if(!(_loc15_ && Boolean(_loc1_)))
         {
            super.commitProperties();
            if(_loc14_ || Boolean(_loc2_))
            {
               §§push(this._dataIsDirty);
               if(_loc14_ || Boolean(_loc1_))
               {
                  §§push(§§pop());
                  if(_loc15_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr83);
               }
               if(§§pop())
               {
                  if(_loc14_)
                  {
                     §§pop();
                     if(_loc15_ && Boolean(_loc3_))
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
            addr83:
            if(§§pop())
            {
               if(_loc14_)
               {
                  this._dataIsDirty = false;
               }
            }
            if(this._valueInvalidated)
            {
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  this._valueInvalidated = false;
                  if(!(_loc15_ && Boolean(this)))
                  {
                     _loc4_ = int(this.itemList.dataGroup.getItemIndicesInView()[0]);
                  }
               }
               _loc5_ = this.itemList.dataGroup.getElementAt(_loc4_) as CitySquareDepositItemRenderer;
               §§push(_loc5_.numericStepper);
               if(_loc14_)
               {
                  addr302:
                  §§push(§§pop().value);
                  if(_loc14_ || Boolean(_loc1_))
                  {
                     §§push(0);
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() > §§pop());
                        if(_loc14_)
                        {
                           _loc6_ = §§pop();
                           if(_loc14_)
                           {
                              §§push(_loc5_.depositData.playerStock > 0);
                              if(_loc14_ || Boolean(_loc2_))
                              {
                              }
                              addr291:
                              _loc8_ = §§pop();
                              if(_loc14_ || Boolean(_loc1_))
                              {
                              }
                           }
                           §§push(_loc5_.numericStepper);
                        }
                        _loc7_ = §§pop();
                        if(!_loc15_)
                        {
                           §§push(_loc5_.numericStepper);
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              §§push(§§pop().value);
                              if(_loc14_ || Boolean(this))
                              {
                                 §§push(_loc5_.depositData);
                                 if(!_loc15_)
                                 {
                                    §§push(§§pop().eventStockTarget);
                                    if(_loc14_)
                                    {
                                       §§push(§§pop() <= §§pop() - _loc5_.depositData.eventStock);
                                       if(!(_loc15_ && Boolean(_loc1_)))
                                       {
                                          §§goto(addr291);
                                       }
                                       addr306:
                                       _loc9_ = §§pop();
                                       if(!_loc15_)
                                       {
                                          §§push(this.depositButton);
                                          if(_loc14_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc6_);
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop());
                                                if(_loc14_)
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc15_ && Boolean(this)))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         addr388:
                                                         if(_loc14_)
                                                         {
                                                            §§pop();
                                                            if(!(_loc15_ && Boolean(_loc3_)))
                                                            {
                                                               §§push(_loc8_);
                                                               if(_loc14_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc14_ || Boolean(_loc2_))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr373:
                                                            §§push(_loc7_);
                                                            if(_loc14_ || Boolean(this))
                                                            {
                                                            }
                                                            addr396:
                                                            §§push(§§pop());
                                                         }
                                                         §§push(§§pop());
                                                         if(!(_loc15_ && Boolean(this)))
                                                         {
                                                            §§goto(addr396);
                                                         }
                                                         §§pop();
                                                      }
                                                      §§push(§§pop());
                                                      if(!(_loc15_ && Boolean(_loc1_)))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc15_)
                                                            {
                                                               §§pop();
                                                               if(!_loc15_)
                                                               {
                                                                  §§goto(addr373);
                                                               }
                                                            }
                                                            §§goto(addr388);
                                                         }
                                                         §§goto(addr373);
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc14_)
                                                      {
                                                         §§goto(addr388);
                                                      }
                                                   }
                                                }
                                                addr410:
                                                §§pop().enabled = §§pop();
                                             }
                                             addr409:
                                             §§goto(addr410);
                                             §§push(§§pop());
                                          }
                                          §§push(_loc9_);
                                          if(_loc14_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr409);
                                          }
                                          §§goto(addr410);
                                       }
                                    }
                                 }
                                 addr304:
                                 §§push(§§pop().playerStock);
                              }
                           }
                        }
                     }
                     §§goto(addr306);
                     §§push(§§pop() <= §§pop());
                  }
                  §§goto(addr304);
                  §§push(_loc5_.depositData);
               }
               §§goto(addr302);
               §§push(§§pop().value);
            }
            return;
            §§push(Boolean(this._data));
         }
         _loc1_ = new ArrayList();
         for each(_loc2_ in this._data.eventList[0].listOfChallenges)
         {
            if(_loc14_ || Boolean(this))
            {
               if(_loc2_.state != QuestSystemStateConst.VALID)
               {
                  continue;
               }
               if(!_loc14_)
               {
                  continue;
               }
            }
            var _loc12_:int = 0;
            if(!_loc15_)
            {
               for each(_loc3_ in _loc2_.listOfSteps)
               {
                  if(!_loc15_)
                  {
                     if(_loc3_.eventStockTarget > _loc3_.eventStock)
                     {
                        if(_loc14_)
                        {
                           _loc1_.addItem(_loc3_);
                        }
                     }
                  }
               }
            }
         }
         if(_loc14_ || Boolean(_loc1_))
         {
            this.itemList.dataProvider = _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _CitysquareDepositMinilayer_Array1_c() : Array
      {
         return [this._CitysquareDepositMinilayer_Group1_c(),this._CitysquareDepositMinilayer_MultistateButton1_i()];
      }
      
      private function _CitysquareDepositMinilayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 80;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._CitysquareDepositMinilayer_LocaLabel1_i(),this._CitysquareDepositMinilayer_List1_i(),this._CitysquareDepositMinilayer_UiInfolayerAlignmentLine1_i()];
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr85:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr85);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitysquareDepositMinilayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxHeight = 50;
            if(_loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.maxWidth = 340;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.id = "depositFlavorLabel";
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr98);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr81:
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                     addr98:
                     this.depositFlavorLabel = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr114);
                  }
                  BindingManager.executeBindings(this,"depositFlavorLabel",this.depositFlavorLabel);
                  addr114:
                  return _loc1_;
               }
            }
         }
         §§goto(addr98);
      }
      
      private function _CitysquareDepositMinilayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._CitysquareDepositMinilayer_ClassFactory1_c();
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 40;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr112);
            }
            _loc1_.left = 30;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr68);
         }
         _loc1_.width = 320;
         if(!(_loc2_ && _loc3_))
         {
            addr68:
            _loc1_.setStyle("skinClass",CitySquareDepositSkin);
            if(!_loc2_)
            {
               _loc1_.id = "itemList";
               if(_loc3_)
               {
                  addr79:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr112);
                  }
               }
               this.itemList = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr112);
            }
            BindingManager.executeBindings(this,"itemList",this.itemList);
            addr112:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _CitysquareDepositMinilayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = CitySquareDepositItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CitysquareDepositMinilayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_)
         {
            _loc1_.left = 80;
            if(_loc2_)
            {
               _loc1_.top = 110;
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            _loc1_.right = 300;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.lineId = 0;
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
         }
         _loc1_.id = "uiInfolayerAlignmentLine";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr83);
         }
         addr83:
         this.uiInfolayerAlignmentLine = _loc1_;
         if(_loc2_)
         {
            addr88:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         }
         return _loc1_;
      }
      
      private function _CitysquareDepositMinilayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.libNameLeft = "gui_popups_miniLayer";
            if(_loc2_ || _loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_goto";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.width = 207;
                  if(!_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                     }
                     addr66:
                     _loc1_.addEventListener("click",this.__depositButton_click);
                     if(!_loc3_)
                     {
                        _loc1_.id = "depositButton";
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr95:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr110:
                        BindingManager.executeBindings(this,"depositButton",this.depositButton);
                     }
                  }
                  this.depositButton = _loc1_;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr110);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.bottom = 10;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr66);
         }
         §§goto(addr95);
      }
      
      public function __depositButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleEventButtonClick(param1);
         }
      }
      
      public function ___CitysquareDepositMinilayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___CitysquareDepositMinilayer_MiniLayerWindow1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleRemoved(param1);
         }
      }
      
      private function _CitysquareDepositMinilayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ && Boolean(this))
               {
               }
               addr53:
               return §§pop().§§slot[1];
               addr52:
            }
            addr51:
            §§goto(addr52);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr51);
         }
         §§goto(addr53);
      }
      
      [Bindable(event="propertyChange")]
      public function get depositButton() : MultistateButton
      {
         return this._371311760depositButton;
      }
      
      public function set depositButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._371311760depositButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._371311760depositButton = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get depositFlavorLabel() : LocaLabel
      {
         return this._1798747784depositFlavorLabel;
      }
      
      public function set depositFlavorLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1798747784depositFlavorLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositFlavorLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1798747784depositFlavorLabel = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : List
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177280081itemList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1177280081itemList = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
         addr72:
      }
   }
}

