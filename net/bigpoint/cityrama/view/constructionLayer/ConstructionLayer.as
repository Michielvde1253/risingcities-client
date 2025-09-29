package net.bigpoint.cityrama.view.constructionLayer
{
   import com.greensock.TweenMax;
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.ToolTipEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerMediator;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerStepVo;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerVo;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.skins.VerticalScrollbarList;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class ConstructionLayer extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _2120349464constructionGfx:BriskImageDynaLib;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _1822366839instantBuyButton:MultistateButton;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _188974544levelLabel:LocaLabel;
      
      private var _750240179scrollShadow:BriskImageDynaLib;
      
      private var _1428284810stepList:List;
      
      private var _501248986typeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConstructionLayerVo;
      
      private var _dataDirty:Boolean;
      
      private var _hasInterval:Boolean;
      
      private var _intervalId:uint;
      
      private var _toolTipDirty:Boolean;
      
      private var _toolTipVisible:Boolean;
      
      private var _toolTipEvent:ToolTipEvent;
      
      private var _costs:Number;
      
      public function ConstructionLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr39);
         }
         mx_internal::_document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr39);
         }
         addr39:
         this.width = 775;
         if(!(_loc1_ && Boolean(this)))
         {
            this.height = 440;
            if(_loc2_ || Boolean(this))
            {
               this.styleName = "tabbedConstruction";
               if(!(_loc1_ && _loc1_))
               {
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ConstructionLayer_Array1_c);
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr103);
         }
         this.addEventListener("creationComplete",this.___ConstructionLayer_PaperPopupWindow1_creationComplete);
         if(!_loc1_)
         {
            §§goto(addr103);
         }
         addr103:
         this.addEventListener("removedFromStage",this.___ConstructionLayer_PaperPopupWindow1_removedFromStage);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.addEventListener(ConstructionLayerMediator.START_STEP_NORMAL,this.stepStartedHandler);
            if(!(_loc2_ && _loc3_))
            {
               §§push(this.instantBuyButton);
               if(_loc3_)
               {
                  §§pop().addEventListener(ToolTipEvent.TOOL_TIP_SHOW,this.toolTipShowHandler);
                  if(_loc3_)
                  {
                  }
               }
               addr61:
               §§pop().addEventListener(ToolTipEvent.TOOL_TIP_HIDE,this.toolTipHideHandler);
            }
            §§goto(addr61);
            §§push(this.instantBuyButton);
         }
      }
      
      public function set data(param1:ConstructionLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._data = param1;
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         this._dataDirty = true;
         if(_loc3_)
         {
            invalidateProperties();
         }
         addr40:
      }
      
      public function updateData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._data)
            {
               if(!(_loc2_ && _loc1_))
               {
                  (this.stepList.dataProvider as ArrayCollection).refresh();
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               this._dataDirty = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         invalidateProperties();
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:* = false;
         var _loc2_:ConstructionLayerStepVo = null;
         if(!_loc6_)
         {
            super.commitProperties();
            if(_loc5_ || Boolean(this))
            {
               §§push(Boolean(this._data));
               if(!(_loc6_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(_loc5_ || _loc3_)
                        {
                           §§push(this._dataDirty);
                           if(!_loc6_)
                           {
                              §§push(§§pop());
                              if(_loc6_ && _loc3_)
                              {
                              }
                           }
                        }
                        addr81:
                        this.stepList.dataProvider = this._data.constructionSteps;
                        if(_loc6_ && _loc3_)
                        {
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc5_ || _loc3_)
                     {
                        this._dataDirty = false;
                        if(_loc6_ && _loc1_)
                        {
                        }
                     }
                     §§goto(addr81);
                  }
                  §§goto(addr283);
               }
               addr95:
               _loc1_ = §§pop();
            }
            §§goto(addr95);
            §§push(false);
         }
         var _loc3_:int = 0;
         for each(_loc2_ in this._data.constructionSteps)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               if(_loc2_.state != ConstructionLayerStepVo.STATE_RUNNING)
               {
                  continue;
               }
               if(!_loc6_)
               {
                  this.stepStartedHandler(null);
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
                  addr143:
                  break;
               }
            }
            _loc1_ = true;
            §§goto(addr143);
         }
         if(!_loc6_)
         {
            §§push(_loc1_);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(!§§pop());
               if(_loc5_)
               {
                  if(§§pop())
                  {
                     if(!_loc6_)
                     {
                        §§pop();
                        if(!_loc6_)
                        {
                           §§push(this._hasInterval);
                           if(_loc6_ && Boolean(_loc2_))
                           {
                           }
                        }
                        §§goto(addr239);
                     }
                  }
               }
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc6_ && Boolean(_loc2_))
               {
               }
               addr231:
               this.flavourLabel.text = this._data.flavourLabel;
               if(!_loc6_)
               {
                  addr239:
                  this.setItemGfx();
                  if(!_loc6_)
                  {
                     addr243:
                     this.setItemText();
                     if(!(_loc6_ && Boolean(this)))
                     {
                        this.setButtonLabel();
                        if(_loc6_)
                        {
                        }
                     }
                     this.setConstructionSign();
                     if(_loc5_)
                     {
                        this.scrollShadow.visible = this.scrollShadow.includeInLayout = this._data.constructionSteps.length > 3;
                     }
                  }
                  addr283:
                  return;
               }
               §§goto(addr243);
            }
            addr202:
            TweenMax.delayedCall(0.1,this.keepCurrentStepVisible);
            if(!(_loc6_ && Boolean(this)))
            {
               this.setTabData();
               if(_loc5_ || Boolean(_loc2_))
               {
                  this.headerLabel.text = this._data.headerLabel;
                  if(_loc6_)
                  {
                  }
               }
               §§goto(addr243);
            }
            §§goto(addr231);
         }
         clearInterval(this._intervalId);
         if(_loc5_ || Boolean(_loc2_))
         {
            this._hasInterval = false;
            if(_loc6_)
            {
            }
            §§goto(addr243);
         }
         §§goto(addr202);
      }
      
      private function keepCurrentStepVisible() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:int = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this._data)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr35:
               do
               {
                  if(_loc1_ < this._data.constructionSteps.length)
                  {
                     §§push(this._data);
                     if(_loc3_)
                     {
                        §§push(§§pop().constructionSteps[_loc1_].state == ConstructionLayerStepVo.STATE_RUNNING);
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(this._data);
                           }
                        }
                        if(!§§pop())
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr78:
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              this.stepList.ensureIndexIsVisible(_loc1_);
                              if(_loc2_)
                              {
                              }
                           }
                           break;
                        }
                        continue;
                        break;
                     }
                     §§goto(addr78);
                     §§push(§§pop().constructionSteps[_loc1_].state == ConstructionLayerStepVo.STATE_AVAILABLE);
                  }
                  break;
               }
               while(_loc1_++, _loc3_ || Boolean(_loc1_));
               
            }
            return;
         }
         _loc1_ = 0;
         §§goto(addr35);
      }
      
      private function setConstructionSign() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._data)
            {
               if(_loc3_ || _loc1_)
               {
               }
               addr46:
               this.constructionGfx.visible = this.constructionGfx.includeInLayout = this._data.billboardObject.billboardObjectVo.isUnderConstruction();
            }
            §§goto(addr61);
         }
         if(this.calculateCosts() != 0)
         {
            if(!_loc2_)
            {
               §§goto(addr46);
            }
         }
         addr61:
      }
      
      private function setTabData() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = [];
         var _loc2_:TabsVo = new TabsVo();
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.styleName = "departments";
            if(_loc3_)
            {
               §§push(this._data);
               if(_loc3_ || Boolean(_loc2_))
               {
                  addr74:
                  §§push(§§pop());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§pop();
                           addr85:
                           if(!_loc4_)
                           {
                              §§push(this._data);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        _loc2_.tabLabel = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.title.capital.upgrade");
                        if(_loc3_)
                        {
                           §§goto(addr85);
                        }
                     }
                     §§goto(addr126);
                  }
                  else
                  {
                     _loc2_.tabLabel = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.title.capital.construction");
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
               }
               §§push(§§pop().isUpgrade);
               if(_loc3_)
               {
                  §§push(§§pop());
               }
               §§goto(addr74);
            }
            §§goto(addr121);
         }
         _loc2_.enabled = true;
         if(!_loc4_)
         {
            _loc2_.hasNews = false;
            if(_loc3_)
            {
               _loc1_.push(_loc2_);
               if(_loc3_)
               {
                  addr121:
                  this.tabData = new ArrayCollection(_loc1_);
                  §§goto(addr126);
               }
            }
         }
         addr126:
      }
      
      private function setItemGfx() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§push(this._data);
            if(!_loc3_)
            {
               if(§§pop())
               {
                  addr46:
                  if(_loc2_)
                  {
                     §§push(this._data);
                  }
                  §§push(this.itemGfx);
                  if(_loc2_)
                  {
                     §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(this._data.billboardObject.billboardObjectVo.configPlayfieldItemVo);
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  §§push("FieldItem_");
                  if(_loc2_)
                  {
                     §§push(§§pop() + this._data.billboardObject.billboardObjectVo.configPlayfieldItemVo.gfxId);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push("_level");
                        if(!_loc3_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              §§push(§§pop() + _loc1_);
                              if(_loc3_ && Boolean(_loc1_))
                              {
                              }
                           }
                        }
                        addr114:
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                  }
                  §§goto(addr114);
                  §§push("_big");
               }
               return;
            }
            _loc1_ = §§pop().billboardObject.billboardObjectVo.configPlayfieldItemVo.upgradeLevel + 1;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr46);
            }
         }
         §§goto(addr69);
         §§push(this.itemGfx);
      }
      
      private function setItemText() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         if(!_loc3_)
         {
            §§push(this._data);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this._data);
                     if(_loc2_)
                     {
                     }
                     addr63:
                     if(!§§pop().isUpgrade)
                     {
                        if(_loc2_)
                        {
                        }
                        addr92:
                     }
                     else
                     {
                        §§push(this.typeLabel);
                     }
                     addr99:
                     §§pop().text = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.instantLabel.upgrade");
                     addr95:
                  }
                  addr67:
                  §§push(this.typeLabel);
                  if(_loc2_)
                  {
                     §§push(LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.instantLabel.construction"));
                     if(!_loc3_)
                     {
                        §§pop().text = §§pop();
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr92);
                        }
                     }
                  }
                  else
                  {
                     §§goto(addr95);
                  }
                  §§goto(addr99);
               }
            }
            _loc1_ = §§pop().billboardObject.billboardObjectVo.configPlayfieldItemVo.upgradeLevel + 1;
            if(!_loc3_)
            {
               this.levelLabel.text = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.levelLabel",[_loc1_]);
               if(_loc2_)
               {
                  §§goto(addr63);
                  §§push(this._data);
               }
               §§goto(addr92);
            }
            §§goto(addr67);
         }
      }
      
      private function calculateCosts() : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConstructionLayerStepVo = null;
         if(_loc6_)
         {
            this._costs = 0;
         }
         var _loc1_:Boolean = false;
         for each(_loc2_ in this._data.constructionSteps)
         {
            if(_loc6_)
            {
               §§push(this);
               §§push(this._costs);
               if(!_loc5_)
               {
                  §§push(§§pop() + _loc2_.instantFinishCost);
               }
               §§pop()._costs = §§pop();
               if(!(_loc6_ || Boolean(this)))
               {
                  continue;
               }
               if(_loc2_.state == ConstructionLayerStepVo.STATE_DONE)
               {
                  continue;
               }
               if(!_loc6_)
               {
                  continue;
               }
            }
            _loc1_ = true;
         }
         if(!(_loc5_ && _loc1_))
         {
            this._costs = Math.floor(this._costs);
            if(_loc6_)
            {
               §§push(this._costs);
               if(!_loc5_)
               {
                  if(§§pop() < 1)
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        if(_loc1_)
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        else
                        {
                           this._costs = 0;
                        }
                     }
                  }
                  addr129:
                  §§push(this._costs);
               }
               return §§pop();
            }
            addr125:
            §§goto(addr129);
         }
         this._costs = 1;
         if(_loc6_ || Boolean(this))
         {
            §§goto(addr125);
         }
         §§goto(addr129);
      }
      
      private function setButtonLabel() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = NaN;
         if(_loc2_)
         {
            §§push(this._data);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(this.calculateCosts());
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§push(§§pop());
                        if(_loc2_)
                        {
                           _loc1_ = §§pop();
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(_loc1_);
                           }
                        }
                     }
                     if(§§pop() == 0)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     else
                     {
                        §§push(this.instantBuyButton);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this._data.rcStock);
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              §§pop().showPlus = §§pop() < _loc1_;
                              if(!_loc3_)
                              {
                                 addr111:
                                 §§push(this.instantBuyButton);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(LocaUtils.getThousendSeperatedNumber(_loc1_));
                                    if(_loc2_)
                                    {
                                       §§pop().label = §§pop();
                                       if(_loc2_ || _loc3_)
                                       {
                                       }
                                       addr181:
                                    }
                                    addr178:
                                    §§pop().toolTip = §§pop();
                                    if(!_loc3_)
                                    {
                                       §§goto(addr181);
                                    }
                                 }
                                 §§pop().toolTip = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.button.tooltip.instantFinishAll.construction",[LocaUtils.getThousendSeperatedNumber(_loc1_)]);
                                 addr184:
                              }
                              §§push(this.instantBuyButton);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr184);
                           }
                           addr138:
                           §§pop().priceToConfirm = §§pop();
                           if(!_loc3_)
                           {
                              §§push(this._data);
                           }
                           §§goto(addr181);
                        }
                     }
                     §§goto(addr138);
                     §§push(_loc1_);
                  }
                  dispatchEvent(new Event(Event.CLOSE));
                  if(!_loc3_)
                  {
                     return;
                  }
                  §§goto(addr111);
               }
               §§goto(addr193);
            }
            if(§§pop().isUpgrade)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr193);
            }
            else
            {
               §§push(this.instantBuyButton);
            }
            §§goto(addr111);
         }
         §§push(this.instantBuyButton);
         if(!(_loc3_ && _loc2_))
         {
            §§push(LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.button.tooltip.instantFinishAll.upgrade",[LocaUtils.getThousendSeperatedNumber(_loc1_)]));
            if(!_loc3_)
            {
               §§goto(addr178);
            }
            addr193:
            return;
         }
         §§goto(addr111);
         §§goto(addr111);
      }
      
      private function instantBuyButton_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = 0;
         if(_loc4_)
         {
            §§push(this._data);
            if(_loc4_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§push(this._data);
                     if(!(_loc5_ && _loc3_))
                     {
                        §§push(§§pop().isUpgrade);
                        if(!_loc5_)
                        {
                           if(§§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§push(this._data);
                                 if(_loc5_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                           addr199:
                           this.constructionGfx.visible = this.constructionGfx.includeInLayout = false;
                        }
                        addr125:
                        addr126:
                        if(!§§pop())
                        {
                           if(_loc5_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr199);
                        }
                        addr148:
                        §§push(this.itemGfx);
                        §§push("FieldItem_");
                        if(!_loc5_)
                        {
                           §§push(§§pop() + this._data.billboardObject.billboardObjectVo.configPlayfieldItemVo.gfxId);
                           if(_loc4_)
                           {
                              §§push("_level");
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop() + _loc2_);
                                    if(_loc5_ && Boolean(param1))
                                    {
                                    }
                                 }
                                 §§push("_big");
                              }
                              §§push(§§pop() + §§pop());
                           }
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!_loc5_)
                        {
                           §§goto(addr199);
                        }
                     }
                     §§push(§§pop().billboardObject);
                     if(_loc4_)
                     {
                        §§push(§§pop().billboardObjectVo);
                        if(!(_loc5_ && _loc3_))
                        {
                           §§push(int(§§pop().configPlayfieldItemVo.upgradeLevel + 1));
                           if(_loc4_)
                           {
                              _loc2_ = §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                              }
                              §§goto(addr199);
                           }
                           addr140:
                           _loc2_ = §§pop();
                           if(_loc4_ || Boolean(param1))
                           {
                              §§goto(addr148);
                           }
                           §§goto(addr199);
                        }
                        addr122:
                        §§push(§§pop().isUnderConstruction());
                        if(_loc4_)
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr126);
                     }
                     addr121:
                     §§goto(addr122);
                     §§push(§§pop().billboardObjectVo);
                  }
                  §§push(this._data);
                  if(_loc5_ && Boolean(this))
                  {
                  }
                  addr120:
                  §§goto(addr121);
                  §§push(§§pop().billboardObject);
               }
               return;
            }
            §§push(§§pop().isUpgrade);
            if(_loc4_)
            {
               §§push(§§pop());
               if(!(_loc5_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§pop();
                        if(!_loc5_)
                        {
                           §§goto(addr120);
                           §§push(this._data);
                        }
                        §§goto(addr199);
                     }
                  }
               }
            }
            §§goto(addr125);
         }
         §§push(_loc2_);
         if(_loc4_)
         {
            §§push(int(§§pop() + 1));
         }
         §§goto(addr140);
      }
      
      private function instantBuyButton_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.setItemGfx();
            if(!(_loc3_ && Boolean(this)))
            {
               this.setConstructionSign();
            }
         }
      }
      
      private function instantBuyButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.instantBuyButton.enabled = false;
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         dispatchEvent(new Event(ConstructionLayerMediator.INSTANT_FINISH_ALL));
         addr28:
      }
      
      private function stepStartedHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._hasInterval)
            {
               if(!(_loc2_ && _loc3_))
               {
                  clearInterval(this._intervalId);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            this._intervalId = setInterval(this.updateRunningStep,1000);
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         this._hasInterval = true;
         addr73:
      }
      
      private function updateRunningStep() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._costs);
         if(_loc3_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(!(_loc2_ && _loc2_))
         {
            this.setButtonLabel();
            if(!(_loc2_ && Boolean(this)))
            {
               if(_loc1_ != this._costs)
               {
                  if(_loc3_)
                  {
                     this._toolTipDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr70);
            }
            §§goto(addr66);
         }
         if(this._toolTipVisible)
         {
            if(!_loc2_)
            {
               addr66:
               this.toolTipShowHandler(this._toolTipEvent);
               §§goto(addr70);
            }
         }
         addr70:
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._hasInterval)
            {
               if(!(_loc3_ && _loc3_))
               {
                  clearInterval(this._intervalId);
               }
            }
         }
      }
      
      protected function toolTipHideHandler(param1:ToolTipEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._toolTipVisible = false;
         }
      }
      
      private function toolTipShowHandler(param1:ToolTipEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = NaN;
         if(_loc4_)
         {
            this._toolTipVisible = true;
            if(!_loc5_)
            {
               this._toolTipEvent = param1;
               if(_loc4_ || Boolean(this))
               {
                  if(this._toolTipDirty)
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
            }
            param1.toolTip.text = this.instantBuyButton.toolTip = LocaUtils.getString("rcl.booklayer.constructionLayer","rcl.booklayer.constructionLayer.button.tooltip.instantFinishStep." + (this._data.isUpgrade ? "upgrade" : "construction"),[_loc2_]);
            §§goto(addr52);
         }
         §§push(this.calculateCosts());
         if(_loc4_)
         {
            §§push(§§pop());
         }
         _loc2_ = §§pop();
         if(_loc4_)
         {
            addr52:
            §§goto(addr85);
         }
         addr85:
      }
      
      private function _ConstructionLayer_Array1_c() : Array
      {
         return [this._ConstructionLayer_VGroup1_c()];
      }
      
      private function _ConstructionLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.gap = 0;
               addr51:
               if(_loc2_)
               {
               }
               §§goto(addr82);
            }
            §§goto(addr63);
         }
         _loc1_.top = -28;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr51);
         }
         addr63:
         _loc1_.mxmlContent = [this._ConstructionLayer_Group1_c(),this._ConstructionLayer_VGroup2_c(),this._ConstructionLayer_HGroup3_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _ConstructionLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 55;
               if(_loc3_)
               {
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._ConstructionLayer_HGroup1_c(),this._ConstructionLayer_HGroup2_c()];
         if(_loc2_)
         {
            §§goto(addr62);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ConstructionLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr93);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._ConstructionLayer_BlueBarComponent1_c()];
               if(_loc2_ || _loc2_)
               {
               }
               addr90:
               _loc1_.document = this;
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr90);
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _ConstructionLayer_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_)
            {
               _loc1_.height = 33;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr47);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr47);
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr41);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            §§goto(addr41);
         }
         addr41:
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._ConstructionLayer_BriskImageDynaLib1_c(),this._ConstructionLayer_Group2_c()];
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr72);
            }
         }
         addr72:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_upgrade";
               if(_loc2_)
               {
               }
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _ConstructionLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 18;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ConstructionLayer_LocaLabel1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _ConstructionLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.maxWidth = 500;
               if(_loc3_)
               {
                  _loc1_.styleName = "sixteenWhiteCenter";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr47:
            _loc1_.id = "headerLabel";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
            §§goto(addr89);
         }
         _loc1_.top = 4;
         if(!_loc2_)
         {
            §§goto(addr47);
         }
         addr79:
         this.headerLabel = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr89:
            BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 40;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr90:
                        _loc1_.document = this;
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ConstructionLayer_LocaLabel2_i()];
               addr61:
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr80);
               }
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr90);
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.maxWidth = 500;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
            _loc1_.id = "flavourLabel";
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr67);
            }
         }
         BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
         addr67:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
         }
         this.flavourLabel = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 280;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr66);
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._ConstructionLayer_Group3_c(),this._ConstructionLayer_Group6_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr63:
                  _loc1_.document = this;
                  §§goto(addr66);
               }
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _ConstructionLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 190;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ConstructionLayer_Group4_c(),this._ConstructionLayer_Group5_c(),this._ConstructionLayer_BriskMCDynaLib2_c()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr77);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _ConstructionLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.bottom = 0;
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.mxmlContent = [this._ConstructionLayer_BriskMCDynaLib1_c(),this._ConstructionLayer_VGroup3_c()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr62);
               }
            }
         }
         addr62:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaMCSourceName = "postit_bg";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.width = 193;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               _loc1_.height = 95;
               if(_loc3_)
               {
               }
               addr79:
               _loc1_.document = this;
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr79);
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _ConstructionLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.height = 70;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.verticalAlign = "bottom";
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr104:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr109:
                        _loc1_.document = this;
                     }
                  }
                  §§goto(addr112);
               }
               _loc1_.bottom = 15;
               if(_loc3_ && _loc2_)
               {
               }
               addr112:
               return _loc1_;
            }
         }
         _loc1_.gap = 2;
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._ConstructionLayer_LocaLabel3_i(),this._ConstructionLayer_LocaLabel4_i(),this._ConstructionLayer_MultistateButton1_i()];
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr104);
            }
         }
         §§goto(addr109);
      }
      
      private function _ConstructionLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.styleName = "elevenDarkCenter";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.maxWidth = 170;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "typeLabel";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr78:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr83:
                  this.typeLabel = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     addr93:
                     BindingManager.executeBindings(this,"typeLabel",this.typeLabel);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _ConstructionLayer_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.styleName = "thirteenBlueCenter";
               if(_loc3_)
               {
               }
            }
            _loc1_.maxWidth = 170;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.id = "levelLabel";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            this.levelLabel = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"levelLabel",this.levelLabel);
         addr89:
         return _loc1_;
      }
      
      private function _ConstructionLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 160;
            if(_loc3_ || _loc2_)
            {
               _loc1_.imageNameLeft = "dd_button_icon";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.libNameLeft = "gui_resources_icons";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.useConfirmation = true;
                     if(!_loc2_)
                     {
                        _loc1_.addEventListener("rollOver",this.__instantBuyButton_rollOver);
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr93:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr105:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr120);
               }
            }
            this.instantBuyButton = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr120);
         }
         _loc1_.addEventListener("rollOut",this.__instantBuyButton_rollOut);
         if(_loc3_ || Boolean(this))
         {
            _loc1_.addEventListener("click",this.__instantBuyButton_click);
            if(_loc3_)
            {
            }
            addr120:
            BindingManager.executeBindings(this,"instantBuyButton",this.instantBuyButton);
            return _loc1_;
         }
         _loc1_.id = "instantBuyButton";
         if(_loc3_)
         {
            §§goto(addr93);
         }
         §§goto(addr105);
      }
      
      public function __instantBuyButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.instantBuyButton_rollOverHandler(param1);
         }
      }
      
      public function __instantBuyButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.instantBuyButton_rollOutHandler(param1);
         }
      }
      
      public function __instantBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.instantBuyButton_clickHandler(param1);
         }
      }
      
      private function _ConstructionLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ConstructionLayer_BriskImageDynaLib2_c(),this._ConstructionLayer_HGroup4_c(),this._ConstructionLayer_HGroup5_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc2_)
            {
            }
            addr46:
            _loc1_.document = this;
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "architect_blueprint_big";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr49:
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _ConstructionLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               _loc1_.mxmlContent = [this._ConstructionLayer_BriskImageDynaLib3_i()];
               §§goto(addr52);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               addr52:
               if(_loc2_ && Boolean(this))
               {
               }
               _loc1_.document = this;
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr52);
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "itemGfx";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr58:
                     BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
                  }
               }
            }
            §§goto(addr64);
         }
         this.itemGfx = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr58);
         }
         addr64:
         return _loc1_;
      }
      
      private function _ConstructionLayer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            addr71:
            _loc1_.document = this;
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._ConstructionLayer_BriskImageDynaLib4_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr74:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _ConstructionLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "construction_sign";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "constructionGfx";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  addr79:
                  this.constructionGfx = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr79);
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"constructionGfx",this.constructionGfx);
         addr90:
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = -5;
               if(_loc2_ && _loc3_)
               {
               }
               addr69:
               _loc1_.document = this;
            }
            §§goto(addr72);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _ConstructionLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.width = 542;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.height = 271;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ConstructionLayer_DebossedBackgroundComponent1_c(),this._ConstructionLayer_List1_i(),this._ConstructionLayer_BriskImageDynaLib5_i()];
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._ConstructionLayer_ClassFactory1_c();
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.useVirtualLayout = false;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr88:
                     _loc1_.id = "stepList";
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr131);
                  }
                  §§goto(addr98);
               }
               addr72:
               _loc1_.right = 4;
               if(_loc2_)
               {
                  _loc1_.setStyle("skinClass",VerticalScrollbarList);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr88);
                  }
               }
               §§goto(addr88);
            }
            BindingManager.executeBindings(this,"stepList",this.stepList);
            §§goto(addr88);
         }
         _loc1_.top = 2;
         if(!_loc3_)
         {
            _loc1_.bottom = 2;
            if(_loc2_)
            {
               §§goto(addr72);
            }
            addr98:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr131);
               }
            }
            this.stepList = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr131:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _ConstructionLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = ConstructionStepItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ConstructionLayer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "shadow_bottom";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 3;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr84);
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr84);
                     }
                     addr84:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
               addr57:
               _loc1_.right = 2;
               if(_loc3_)
               {
                  _loc1_.id = "scrollShadow";
                  if(_loc3_)
                  {
                     §§goto(addr67);
                  }
                  addr99:
                  BindingManager.executeBindings(this,"scrollShadow",this.scrollShadow);
                  return _loc1_;
               }
               §§goto(addr84);
            }
            _loc1_.left = 2;
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr84);
         }
         this.scrollShadow = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr84);
      }
      
      public function ___ConstructionLayer_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___ConstructionLayer_PaperPopupWindow1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.removedFromStageHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get constructionGfx() : BriskImageDynaLib
      {
         return this._2120349464constructionGfx;
      }
      
      public function set constructionGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2120349464constructionGfx;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionGfx",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._2120349464constructionGfx = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._949820541flavourLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._949820541flavourLabel = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1166031975headerLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1166031975headerLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get instantBuyButton() : MultistateButton
      {
         return this._1822366839instantBuyButton;
      }
      
      public function set instantBuyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1822366839instantBuyButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"instantBuyButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1822366839instantBuyButton = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGfx() : BriskImageDynaLib
      {
         return this._2116181862itemGfx;
      }
      
      public function set itemGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2116181862itemGfx;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2116181862itemGfx = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelLabel() : LocaLabel
      {
         return this._188974544levelLabel;
      }
      
      public function set levelLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._188974544levelLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._188974544levelLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollShadow() : BriskImageDynaLib
      {
         return this._750240179scrollShadow;
      }
      
      public function set scrollShadow(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._750240179scrollShadow;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._750240179scrollShadow = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollShadow",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepList() : List
      {
         return this._1428284810stepList;
      }
      
      public function set stepList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1428284810stepList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepList",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1428284810stepList = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get typeLabel() : LocaLabel
      {
         return this._501248986typeLabel;
      }
      
      public function set typeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._501248986typeLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._501248986typeLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"typeLabel",_loc2_,param1));
         addr68:
      }
   }
}

