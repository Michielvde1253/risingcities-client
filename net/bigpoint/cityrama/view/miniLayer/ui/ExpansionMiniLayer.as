package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.miniLayer.vo.ExpansionMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.PriceComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class ExpansionMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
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
      
      private var _306158375buyExpansion:MultistateButton;
      
      private var _1253508016costComponent:StickyNoteComponent;
      
      private var _450449222costHeader:PostitHeaderComponent;
      
      private var _94849606costs:PriceComponent;
      
      private var _1255424046ddButton:DynamicPlusButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _150471954instantDDText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _1935734112saleIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _expansionData:ExpansionMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function ExpansionMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 540;
                  if(_loc1_ && _loc2_)
                  {
                  }
                  addr83:
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ExpansionMiniLayer_Array1_c);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr96);
               }
               §§goto(addr91);
            }
         }
         this.height = 313;
         if(!(_loc1_ && _loc1_))
         {
            this.showAttentionSign = true;
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr83);
         }
         addr91:
         this.addEventListener("creationComplete",this.___ExpansionMiniLayer_MiniLayerWindow1_creationComplete);
         addr96:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.title = LocaUtils.getString("rcl.miniLayer.expansion","rcl.miniLayer.expansion.title");
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         this.flavourText.text = LocaUtils.getString("rcl.miniLayer.expansion","rcl.miniLayer.expansion.flavour");
         if(!_loc3_)
         {
            §§push(this.buyExpansion);
            if(_loc2_ || _loc3_)
            {
               §§push(LocaUtils.getString("rcl.miniLayer.expansion","rcl.miniLayer.expansion.button"));
               if(_loc2_ || Boolean(param1))
               {
                  §§pop().label = §§pop();
                  if(!_loc3_)
                  {
                     §§goto(addr74);
                  }
                  addr74:
                  this.costHeader.text = LocaUtils.getString("rcl.miniLayer.expansion","rcl.miniLayer.expansion.costs").toUpperCase();
                  if(_loc2_)
                  {
                     addr94:
                     this.buyExpansion.toolTip = LocaUtils.getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.expansion.button"));
                  }
                  return;
               }
            }
         }
         §§goto(addr94);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.commitProperties();
            if(_loc3_ || _loc2_)
            {
               §§push(Boolean(this._expansionData));
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr237);
                     }
                  }
                  §§goto(addr57);
               }
               addr56:
               addr57:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     this._isDirty = false;
                     if(_loc3_ || _loc3_)
                     {
                        §§push(this.ddButton);
                        if(_loc3_ || _loc3_)
                        {
                           addr124:
                           §§push(this._expansionData);
                           if(_loc3_)
                           {
                              addr127:
                              §§push(§§pop().realCurrencyCosts);
                              if(!_loc2_)
                              {
                                 addr129:
                                 §§push(this._expansionData);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    addr130:
                                    §§push(§§pop().currentRealCurrency);
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop() <= §§pop());
                                       if(_loc3_)
                                       {
                                          §§pop().showSparkle = §§pop();
                                          if(!_loc2_)
                                          {
                                             §§push(this.ddButton);
                                             if(_loc2_)
                                             {
                                             }
                                             addr144:
                                             §§pop().priceToConfirm = this._expansionData.realCurrencyCosts;
                                             addr141:
                                             addr143:
                                             if(!_loc2_)
                                             {
                                                this.instantDDText.text = LocaUtils.getString("rcl.miniLayer.expansion","rcl.miniLayer.expansion.instant",[this._expansionData.realCurrencyCosts]);
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   §§push(this.costs);
                                                   if(_loc3_)
                                                   {
                                                      §§pop().affordable = this._expansionData.affordable;
                                                      if(_loc3_ || _loc3_)
                                                      {
                                                      }
                                                   }
                                                   addr182:
                                                   §§pop().priceLabel = LocaUtils.getThousendSeperatedNumber(this._expansionData.costs);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                             this.buyExpansion.enabled = this._expansionData.affordable;
                                          }
                                       }
                                       addr131:
                                       §§pop().showPlus = §§pop();
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§goto(addr141);
                                          §§push(this.ddButton);
                                       }
                                    }
                                    §§goto(addr131);
                                    §§push(§§pop() > §§pop());
                                 }
                                 §§goto(addr130);
                                 §§push(§§pop().currentRealCurrency);
                              }
                              §§goto(addr129);
                              §§push(this._expansionData);
                           }
                           §§push(§§pop().realCurrencyCosts);
                           if(!_loc2_)
                           {
                              §§goto(addr127);
                           }
                           §§goto(addr144);
                        }
                        §§push(this._expansionData);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr124);
                        }
                        §§goto(addr143);
                     }
                     this.saleIcon.visible = this.saleIcon.includeInLayout = this._expansionData.onSale;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr182);
                  §§push(this.costs);
               }
               addr237:
               return;
               §§push(§§pop());
            }
            attentionSign.visible = attentionSign.includeInLayout = !this._expansionData.onSale;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr144);
            }
            §§goto(addr237);
         }
         §§push(this._isDirty);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr56);
         }
         §§goto(addr57);
      }
      
      public function setData(param1:ExpansionMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._expansionData))
            {
               if(_loc2_)
               {
                  this._isDirty = true;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this._expansionData = param1;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr64);
         }
         this.invalidateProperties();
         addr64:
      }
      
      private function _ExpansionMiniLayer_Array1_c() : Array
      {
         return [this._ExpansionMiniLayer_BriskImageDynaLib1_i(),this._ExpansionMiniLayer_VGroup1_i()];
      }
      
      private function _ExpansionMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.top = -60;
            if(!_loc3_)
            {
               _loc1_.left = -30;
               if(_loc2_)
               {
               }
               addr79:
               _loc1_.id = "saleIcon";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr106);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr106:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr111:
                     this.saleIcon = _loc1_;
                     if(!_loc3_)
                     {
                        addr116:
                        BindingManager.executeBindings(this,"saleIcon",this.saleIcon);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr116);
            }
            §§goto(addr111);
         }
         _loc1_.dynaLibName = "gui_popups_miniLayer";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaBmpSourceName = "minilayer_sale_icon";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 77;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 72;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            §§goto(addr79);
         }
         §§goto(addr111);
      }
      
      private function _ExpansionMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr115);
         }
         _loc1_.paddingTop = 10;
         if(!_loc2_)
         {
            _loc1_.paddingBottom = 45;
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.gap = 10;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.mxmlContent = [this._ExpansionMiniLayer_LocaLabel1_i(),this._ExpansionMiniLayer_StickyNoteComponent1_i(),this._ExpansionMiniLayer_HGroup1_c()];
            if(_loc3_ || Boolean(this))
            {
               addr88:
               _loc1_.id = "mainGroup";
               if(!(_loc2_ && _loc2_))
               {
                  addr98:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr115);
                     }
                  }
               }
               addr115:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr120:
                  this.mainGroup = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
                  }
               }
               return _loc1_;
            }
            §§goto(addr98);
         }
         §§goto(addr120);
      }
      
      private function _ExpansionMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.height = 45;
            if(_loc3_)
            {
               _loc1_.percentWidth = 85;
               if(_loc2_)
               {
               }
               addr47:
               _loc1_.id = "flavourText";
               if(_loc3_)
               {
                  addr52:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.flavourText = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            _loc1_.styleName = "miniLayerFlavourText";
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr47);
            }
            §§goto(addr52);
         }
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.width = 215;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 110;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.tapeTop = true;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ExpansionMiniLayer_Array3_c);
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr111:
                     BindingManager.executeBindings(this,"costComponent",this.costComponent);
                     §§goto(addr117);
                  }
               }
               §§goto(addr84);
            }
            _loc1_.id = "costComponent";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr84:
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr117:
                     return _loc1_;
                  }
                  §§goto(addr111);
               }
            }
         }
         this.costComponent = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
         }
         §§goto(addr111);
      }
      
      private function _ExpansionMiniLayer_Array3_c() : Array
      {
         return [this._ExpansionMiniLayer_VGroup2_c()];
      }
      
      private function _ExpansionMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr65);
         }
         _loc1_.mxmlContent = [this._ExpansionMiniLayer_PostitHeaderComponent1_i(),this._ExpansionMiniLayer_PriceComponent1_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "costHeader";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr74:
                  BindingManager.executeBindings(this,"costHeader",this.costHeader);
               }
               addr69:
               this.costHeader = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr69);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_PriceComponent1_i() : PriceComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PriceComponent = new PriceComponent();
         if(!_loc3_)
         {
            _loc1_.id = "costs";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr53);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr53);
            }
         }
         BindingManager.executeBindings(this,"costs",this.costs);
         addr53:
         this.costs = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 6;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._ExpansionMiniLayer_Group1_c(),this._ExpansionMiniLayer_DynamicPlusButton1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr65);
            }
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ExpansionMiniLayer_LocaLabel2_i(),this._ExpansionMiniLayer_MultistateButton1_i()];
            if(_loc2_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 185;
            if(_loc2_)
            {
               _loc1_.height = 26;
               if(_loc2_)
               {
                  _loc1_.styleName = "blueMiniLayerText";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            addr71:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr88:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr93:
                     this.instantDDText = _loc1_;
                     if(!(_loc3_ && _loc2_))
                     {
                        BindingManager.executeBindings(this,"instantDDText",this.instantDDText);
                     }
                  }
                  return _loc1_;
               }
            }
            §§goto(addr93);
         }
         _loc1_.id = "instantDDText";
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr71);
         }
         §§goto(addr93);
      }
      
      private function _ExpansionMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 204;
            if(_loc3_)
            {
               _loc1_.imageNameLeft = "icon_expansion";
               if(!_loc2_)
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr52);
               }
               _loc1_.id = "buyExpansion";
               if(!_loc2_)
               {
                  addr52:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr85);
                  }
                  this.buyExpansion = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr52);
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"buyExpansion",this.buyExpansion);
         addr85:
         return _loc1_;
      }
      
      private function _ExpansionMiniLayer_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_)
            {
               _loc1_.useConfirmation = true;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(!_loc2_)
                  {
                     _loc1_.iconLibName = "gui_resources_icons";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr100:
                  this.ddButton = _loc1_;
                  if(!_loc2_)
                  {
                     addr105:
                     BindingManager.executeBindings(this,"ddButton",this.ddButton);
                  }
               }
               addr95:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr100);
               }
            }
            _loc1_.id = "ddButton";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr95);
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr105);
         }
         return _loc1_;
      }
      
      public function ___ExpansionMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyExpansion() : MultistateButton
      {
         return this._306158375buyExpansion;
      }
      
      public function set buyExpansion(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._306158375buyExpansion;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._306158375buyExpansion = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyExpansion",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get costComponent() : StickyNoteComponent
      {
         return this._1253508016costComponent;
      }
      
      public function set costComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1253508016costComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1253508016costComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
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
      public function get costHeader() : PostitHeaderComponent
      {
         return this._450449222costHeader;
      }
      
      public function set costHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._450449222costHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._450449222costHeader = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costHeader",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get costs() : PriceComponent
      {
         return this._94849606costs;
      }
      
      public function set costs(param1:PriceComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._94849606costs;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._94849606costs = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costs",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get ddButton() : DynamicPlusButton
      {
         return this._1255424046ddButton;
      }
      
      public function set ddButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1255424046ddButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._1255424046ddButton = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ddButton",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get instantDDText() : LocaLabel
      {
         return this._150471954instantDDText;
      }
      
      public function set instantDDText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._150471954instantDDText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"instantDDText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._150471954instantDDText = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get saleIcon() : BriskImageDynaLib
      {
         return this._1935734112saleIcon;
      }
      
      public function set saleIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1935734112saleIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1935734112saleIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleIcon",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

