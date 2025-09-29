package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flashx.textLayout.conversion.TextConverter;
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.UIComponent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.miniLayer.vo.UpgradeMiniLayerVo;
   import net.bigpoint.cityrama.view.architectBook.ui.components.ArchitectNeedItemRenderer;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectNeedsSkin;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponentMultiline;
   import net.bigpoint.cityrama.view.common.components.PriceComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class UpgradeQueryMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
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
      
      private var _770913084confirmUpgrade:MultistateButton;
      
      private var _1253508016costComponent:StickyNoteComponent;
      
      private var _450449222costHeader:PostitHeaderComponent;
      
      private var _94849606costs:PriceComponent;
      
      private var _1365864848denyUpgrade:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _1604340842materialComponent:StickyNoteComponent;
      
      private var _1935639916materialHeader:PostitHeaderComponentMultiline;
      
      private var _2115854747materialList:List;
      
      private var _391232536postIts:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _upgradeData:UpgradeMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function UpgradeQueryMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
               }
            }
            this.width = 540;
            if(!(_loc1_ && Boolean(this)))
            {
               this.height = 313;
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr78);
         }
         this.showAttentionSign = true;
         if(!_loc1_)
         {
            §§goto(addr78);
         }
         addr78:
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._UpgradeQueryMiniLayer_Array1_c);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_ || Boolean(this))
            {
               §§push(this._upgradeData);
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        this.invertDepth();
                        if(_loc1_)
                        {
                           this.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.title"));
                           addr229:
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(this._upgradeData);
                              if(_loc1_)
                              {
                                 §§push(§§pop().typeOfBuilding);
                                 if(_loc1_)
                                 {
                                    §§push(UpgradeMiniLayerVo.BUILDING_NORMAL);
                                    if(_loc1_ || _loc2_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc1_ || _loc1_)
                                          {
                                             §§push(this.flavourText);
                                             if(_loc1_)
                                             {
                                                §§pop().textFlow = TextConverter.importToFlow(ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.flavour")),TextConverter.TEXT_FIELD_HTML_FORMAT);
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                §§pop().textFlow = TextConverter.importToFlow(ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.flavourCommercial")),TextConverter.TEXT_FIELD_HTML_FORMAT);
                                                addr123:
                                                if(_loc2_ && Boolean(this))
                                                {
                                                }
                                             }
                                          }
                                          addr281:
                                          this._isDirty = false;
                                       }
                                       else
                                       {
                                          §§push(this._upgradeData);
                                       }
                                       addr151:
                                       §§push(this.confirmUpgrade);
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§pop().label = ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.buttonOk"));
                                          if(_loc1_)
                                          {
                                          }
                                          addr277:
                                          this.setTooltips();
                                          if(!_loc2_)
                                          {
                                             §§goto(addr281);
                                          }
                                       }
                                       §§pop().enabled = this._upgradeData.affordable;
                                       if(_loc1_)
                                       {
                                          §§goto(addr277);
                                       }
                                       §§goto(addr281);
                                    }
                                    addr113:
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§goto(addr123);
                                          §§push(this.flavourText);
                                       }
                                    }
                                    §§goto(addr151);
                                 }
                                 addr111:
                                 §§goto(addr113);
                                 §§push(UpgradeMiniLayerVo.BUILDING_COMMERCIAL);
                              }
                           }
                           §§push(this.costs);
                           if(_loc1_)
                           {
                              §§pop().affordable = this._upgradeData.affordable;
                              if(_loc2_)
                              {
                              }
                              addr269:
                              §§goto(addr151);
                              §§push(this.confirmUpgrade);
                           }
                           §§pop().priceLabel = LocaUtils.getThousendSeperatedNumber(this._upgradeData.costs);
                           if(!_loc2_)
                           {
                              this.materialList.dataProvider = this._upgradeData.materialList;
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr269);
                              }
                              §§goto(addr281);
                           }
                           §§goto(addr277);
                        }
                     }
                     §§goto(addr151);
                  }
                  return;
               }
               §§goto(addr111);
               §§push(§§pop().typeOfBuilding);
            }
            this.denyUpgrade.label = ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.buttonAbort"));
            if(_loc1_ || _loc1_)
            {
               this.costHeader.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.costs"));
               if(_loc1_ || _loc1_)
               {
                  this.materialHeader.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.upgrade"),String("rcl.miniLayer.upgrade.resources"));
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr229);
                  }
               }
               §§goto(addr277);
            }
            §§goto(addr269);
         }
         §§goto(addr229);
         §§push(this.costs);
      }
      
      private function setTooltips() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this.confirmUpgrade.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.upgrade.upgradeButton"));
         }
         §§push(ResourceManager.getInstance().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.upgrade.products.left")));
         if(_loc3_ || _loc2_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(ResourceManager.getInstance().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.upgrade.products.right")));
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc4_ && _loc3_))
         {
            this.materialList.setStyle("tooltipLeft",_loc1_);
            if(_loc4_ && _loc1_)
            {
            }
            §§goto(addr101);
         }
         this.materialList.setStyle("tooltipRight",_loc2_);
         addr101:
      }
      
      public function setData(param1:UpgradeMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._upgradeData))
            {
               if(_loc2_)
               {
                  this._isDirty = true;
                  if(_loc2_)
                  {
                  }
                  addr45:
                  this.invalidateProperties();
               }
               this._upgradeData = param1;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr45);
               }
            }
         }
      }
      
      private function invertDepth() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         while(true)
         {
            if(_loc1_ >= 2)
            {
               if(!_loc3_)
               {
                  §§push(this.costComponent);
                  if(!_loc3_)
                  {
                     §§pop().rightTape.setStyle("top",-5);
                     if(!(_loc3_ && _loc3_))
                     {
                        break;
                     }
                  }
                  addr92:
                  §§pop().leftTape.setStyle("top",5);
                  if(_loc2_ || Boolean(this))
                  {
                     addr105:
                     this.costComponent.leftTape.setStyle("bottom",5);
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§push(this.materialComponent);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§pop().rightTape.setStyle("top",24);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr143:
                        §§push(this.materialComponent);
                     }
                  }
                  §§pop().rightTape.setStyle("bottom",24);
               }
               return;
            }
            addr74:
            UIComponent(this.postIts.getChildAt(_loc1_)).depth = 1 - _loc1_;
            if(_loc3_)
            {
               break;
            }
            _loc1_++;
            if(_loc2_)
            {
               continue;
            }
            §§push(this.costComponent);
            if(!_loc3_)
            {
               §§pop().rightTape.minHeight = 125;
               if(!_loc3_)
               {
                  addr83:
                  §§push(this.costComponent);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr92);
                  }
               }
               §§goto(addr143);
            }
            §§goto(addr105);
         }
         §§push(this.costComponent);
         if(!(_loc3_ && _loc2_))
         {
            §§pop().rightTape.setStyle("bottom",-5);
            if(!_loc3_)
            {
               §§goto(addr74);
            }
            §§goto(addr83);
         }
         §§goto(addr105);
      }
      
      private function _UpgradeQueryMiniLayer_Array1_c() : Array
      {
         return [this._UpgradeQueryMiniLayer_VGroup1_i()];
      }
      
      private function _UpgradeQueryMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.paddingTop = 10;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.paddingBottom = 45;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               addr74:
               _loc1_.id = "mainGroup";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr96:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr111);
                  }
                  this.mainGroup = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr111);
               }
               §§goto(addr96);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr96);
         }
         _loc1_.gap = -20;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_LocaLabel1_i(),this._UpgradeQueryMiniLayer_HGroup1_i(),this._UpgradeQueryMiniLayer_Group2_c(),this._UpgradeQueryMiniLayer_HGroup3_c()];
            if(_loc3_)
            {
            }
            addr111:
            BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _UpgradeQueryMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 45;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 85;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.styleName = "miniLayerFlavourText";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr89:
                     this.flavourText = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr99:
                        BindingManager.executeBindings(this,"flavourText",this.flavourText);
                     }
                  }
               }
               _loc1_.id = "flavourText";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr84);
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr99);
            }
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = -23;
            if(!_loc3_)
            {
               _loc1_.top = -45;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.height = 170;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_StickyNoteComponent1_i(),this._UpgradeQueryMiniLayer_StickyNoteComponent2_i()];
                        if(_loc2_)
                        {
                           _loc1_.id = "postIts";
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        addr97:
                        BindingManager.executeBindings(this,"postIts",this.postIts);
                        §§goto(addr103);
                     }
                  }
               }
            }
            addr82:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr92);
            }
            §§goto(addr97);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr82);
            }
            §§goto(addr97);
         }
         addr92:
         this.postIts = _loc1_;
         if(_loc3_)
         {
         }
         addr103:
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 220;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 115;
               if(!_loc2_)
               {
                  _loc1_.tapeLeft = true;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr112);
               }
            }
            _loc1_.tapeRight = true;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._UpgradeQueryMiniLayer_Array4_c);
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "costComponent";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr122);
               }
               addr107:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr112);
               }
            }
            §§goto(addr112);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr107);
            }
            §§goto(addr122);
         }
         addr112:
         this.costComponent = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr122:
            BindingManager.executeBindings(this,"costComponent",this.costComponent);
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_Array4_c() : Array
      {
         return [this._UpgradeQueryMiniLayer_VGroup2_c()];
      }
      
      private function _UpgradeQueryMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_PostitHeaderComponent1_i(),this._UpgradeQueryMiniLayer_HGroup2_c()];
               if(_loc3_ && _loc3_)
               {
               }
               addr67:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr67);
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "costHeader";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr64:
                  BindingManager.executeBindings(this,"costHeader",this.costHeader);
                  §§goto(addr70);
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr70:
            return _loc1_;
         }
         this.costHeader = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr64);
      }
      
      private function _UpgradeQueryMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_Group1_c(),this._UpgradeQueryMiniLayer_PriceComponent1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 22;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr40);
            }
         }
         _loc1_.document = this;
         addr40:
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_PriceComponent1_i() : PriceComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PriceComponent = new PriceComponent();
         if(!_loc3_)
         {
            _loc1_.id = "costs";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               this.costs = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            BindingManager.executeBindings(this,"costs",this.costs);
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_StickyNoteComponent2_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.width = 240;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 135;
               if(_loc2_)
               {
               }
               §§goto(addr97);
            }
            §§goto(addr82);
         }
         _loc1_.tapeRight = true;
         if(_loc3_)
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._UpgradeQueryMiniLayer_Array7_c);
            if(!_loc2_)
            {
               _loc1_.id = "materialComponent";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr82);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr82:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr92:
                  this.materialComponent = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr97);
            }
            addr97:
            BindingManager.executeBindings(this,"materialComponent",this.materialComponent);
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _UpgradeQueryMiniLayer_Array7_c() : Array
      {
         return [this._UpgradeQueryMiniLayer_VGroup3_c()];
      }
      
      private function _UpgradeQueryMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_PostitHeaderComponentMultiline1_i(),this._UpgradeQueryMiniLayer_List1_i()];
         if(!(_loc3_ && Boolean(this)))
         {
            addr62:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr72:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _UpgradeQueryMiniLayer_PostitHeaderComponentMultiline1_i() : PostitHeaderComponentMultiline
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponentMultiline = new PostitHeaderComponentMultiline();
         if(_loc3_)
         {
            _loc1_.id = "materialHeader";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.materialHeader = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"materialHeader",this.materialHeader);
         addr75:
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.itemRenderer = this._UpgradeQueryMiniLayer_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.setStyle("skinClass",ArchitectNeedsSkin);
               if(!_loc2_)
               {
                  _loc1_.id = "materialList";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                     this.materialList = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"materialList",this.materialList);
            }
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = ArchitectNeedItemRenderer;
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 25;
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 24;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = -30;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._UpgradeQueryMiniLayer_MultistateButton1_i(),this._UpgradeQueryMiniLayer_MultistateButton2_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpgradeQueryMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "icon_check";
               if(!_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.styleName = "confirm";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
                  addr93:
                  BindingManager.executeBindings(this,"confirmUpgrade",this.confirmUpgrade);
                  §§goto(addr99);
               }
               _loc1_.id = "confirmUpgrade";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr99);
                  }
                  §§goto(addr83);
               }
               §§goto(addr93);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr83:
            this.confirmUpgrade = _loc1_;
            if(_loc3_ && _loc3_)
            {
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _UpgradeQueryMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 204;
            if(_loc3_ || _loc2_)
            {
               _loc1_.imageNameLeft = "icon_cancel";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.styleName = "abort";
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               _loc1_.libNameLeft = "gui_popups_miniLayer";
               if(_loc3_)
               {
                  _loc1_.id = "denyUpgrade";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr89:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr99:
               this.denyUpgrade = _loc1_;
               if(!_loc2_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"denyUpgrade",this.denyUpgrade);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr89);
               }
               §§goto(addr104);
            }
            §§goto(addr99);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get confirmUpgrade() : MultistateButton
      {
         return this._770913084confirmUpgrade;
      }
      
      public function set confirmUpgrade(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._770913084confirmUpgrade;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._770913084confirmUpgrade = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"confirmUpgrade",_loc2_,param1));
         addr67:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1253508016costComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
            }
         }
         addr67:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._450449222costHeader = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costHeader",_loc2_,param1));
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
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costs",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._94849606costs = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get denyUpgrade() : MultistateButton
      {
         return this._1365864848denyUpgrade;
      }
      
      public function set denyUpgrade(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1365864848denyUpgrade;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1365864848denyUpgrade = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"denyUpgrade",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._800887486flavourText = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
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
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._273241018mainGroup = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialComponent() : StickyNoteComponent
      {
         return this._1604340842materialComponent;
      }
      
      public function set materialComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1604340842materialComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1604340842materialComponent = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialHeader() : PostitHeaderComponentMultiline
      {
         return this._1935639916materialHeader;
      }
      
      public function set materialHeader(param1:PostitHeaderComponentMultiline) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1935639916materialHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1935639916materialHeader = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialHeader",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialList() : List
      {
         return this._2115854747materialList;
      }
      
      public function set materialList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2115854747materialList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2115854747materialList = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialList",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get postIts() : HGroup
      {
         return this._391232536postIts;
      }
      
      public function set postIts(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._391232536postIts;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._391232536postIts = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"postIts",_loc2_,param1));
            }
         }
      }
   }
}

