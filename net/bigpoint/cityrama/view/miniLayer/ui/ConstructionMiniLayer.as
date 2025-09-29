package net.bigpoint.cityrama.view.miniLayer.ui
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.miniLayer.vo.ConstructionMiniLayerVo;
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponentMultiline;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.NeedItemComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class ConstructionMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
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
      
      private var _1229015684amountLabel:LocaLabel;
      
      private var _1255424046ddButton:DynamicPlusButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _150471954instantDDText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _1604340842materialComponent:Group;
      
      private var _1935639916materialHeader:PostitHeaderComponentMultiline;
      
      private var _1169656716materialImage:NeedItemComponent;
      
      private var _391232536postIts:HGroup;
      
      private var _1182751149startConstruction:MultistateButton;
      
      private var _110364485timer:TimerBarComponent;
      
      private var _500208440timerComponent:StickyNoteComponent;
      
      private var _707097038timerHeader:PostitHeaderComponentMultiline;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _constructionData:ConstructionMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function ConstructionMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc1_))
               {
                  this.width = 540;
                  if(!(_loc1_ && _loc2_))
                  {
                     this.height = 313;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         this.showAttentionSign = true;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr83);
         }
         addr83:
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ConstructionMiniLayer_Array1_c);
         if(_loc2_)
         {
            this.addEventListener("creationComplete",this.___ConstructionMiniLayer_MiniLayerWindow1_creationComplete);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.setTapes();
            if(!_loc2_)
            {
               this.title = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.title");
               if(_loc1_)
               {
               }
               §§goto(addr71);
            }
            this.flavourText.text = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.flavour");
            if(_loc1_)
            {
            }
            §§goto(addr64);
         }
         this.startConstruction.label = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.button");
         if(!_loc2_)
         {
            addr64:
            this.timerHeader.text = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.time");
            §§goto(addr71);
         }
         addr71:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc2_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(!(_loc3_ && _loc2_))
            {
               §§push(Boolean(this._constructionData));
               if(_loc2_)
               {
                  §§goto(addr49);
               }
               §§pop();
               if(_loc2_)
               {
                  §§push(this._isDirty);
                  if(!_loc3_)
                  {
                     §§goto(addr48);
                  }
                  §§goto(addr49);
               }
               §§goto(addr57);
            }
         }
         _loc1_ = new TimerBarComponentVo();
         if(!(_loc3_ && _loc3_))
         {
            §§push(_loc1_);
            §§push(this._constructionData.constructionStepEndTime);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop() - this._constructionData.constructionStepLength);
            }
            §§pop().startTime = §§pop();
            if(!_loc3_)
            {
               _loc1_.currentTime = this._constructionData.constructionCurrentTime;
               if(_loc2_)
               {
                  _loc1_.targetTime = this._constructionData.constructionStepEndTime;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.cycleLength = this._constructionData.constructionStepLength;
                     addr205:
                     if(_loc2_ || _loc2_)
                     {
                        §§push(_loc1_);
                        §§push(this._constructionData.hasStarted);
                        if(_loc2_)
                        {
                           §§push(!§§pop());
                        }
                        §§pop().waitingForStart = §§pop();
                        if(!(_loc3_ && _loc2_))
                        {
                           if(this._constructionData.hasStarted)
                           {
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 _loc1_.userMayStart = true;
                                 if(!_loc3_)
                                 {
                                    this.materialComponent.includeInLayout = false;
                                    if(!_loc3_)
                                    {
                                       this.materialComponent.visible = false;
                                       if(_loc2_)
                                       {
                                       }
                                       addr234:
                                       _loc1_.userMayStart = this._constructionData.materialAvailable;
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                       addr270:
                                       this.startConstruction.enabled = this._constructionData.materialAvailable;
                                       addr265:
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                 }
                                 this.amountLabel.text = this._constructionData.amountNeeded + "x";
                                 if(!_loc3_)
                                 {
                                    this.materialHeader.text = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.resources");
                                    if(!_loc3_)
                                    {
                                       §§goto(addr265);
                                    }
                                 }
                              }
                           }
                           else
                           {
                              this.materialComponent.includeInLayout = true;
                              if(_loc3_)
                              {
                              }
                           }
                           addr288:
                           this.instantDDText.text = LocaUtils.getString("rcl.miniLayer.construction","rcl.miniLayer.construction.instant",[this._constructionData.realCurrencyCosts]);
                           if(!_loc3_)
                           {
                              addr301:
                              §§push(this.ddButton);
                              if(_loc2_ || Boolean(this))
                              {
                                 addr371:
                                 §§push(this._constructionData);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop().hasEnoughRC);
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       §§pop().showSparkle = §§pop();
                                       if(_loc2_ || Boolean(_loc1_))
                                       {
                                          §§push(this.ddButton);
                                          if(!(_loc3_ && Boolean(_loc1_)))
                                          {
                                             §§push(this._constructionData);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§push(§§pop().hasEnoughRC);
                                                if(_loc3_ && _loc3_)
                                                {
                                                }
                                                addr364:
                                                §§pop().showPlus = §§pop();
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr364);
                                    §§push(!§§pop());
                                 }
                                 §§pop().priceToConfirm = §§pop().realCurrencyCosts;
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr369:
                              §§goto(addr371);
                              §§push(this._constructionData);
                           }
                           this.setTooltips();
                        }
                        addr367:
                        §§goto(addr369);
                        §§push(this.ddButton);
                     }
                  }
                  §§goto(addr49);
               }
               §§push(this.timerComponent);
               if(_loc2_)
               {
                  §§push(true);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().tapeLeft = §§pop();
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        §§push(this.startConstruction);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§push(false);
                           if(_loc2_)
                           {
                              §§pop().enabled = §§pop();
                              if(_loc2_)
                              {
                                 §§goto(addr205);
                              }
                              §§goto(addr301);
                           }
                           §§goto(addr367);
                        }
                        §§goto(addr270);
                     }
                     else
                     {
                        §§goto(addr234);
                     }
                  }
                  §§goto(addr234);
               }
               else
               {
                  addr225:
                  §§push(false);
               }
               §§pop().tapeLeft = §§pop();
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr234);
            }
            this.materialComponent.visible = true;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr225);
               §§push(this.timerComponent);
            }
            §§goto(addr367);
         }
         this.setNeeds();
         if(_loc2_)
         {
            this.timer.data = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr288);
            }
         }
         addr49:
         if(§§pop())
         {
            if(_loc3_)
            {
            }
            addr48:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr57:
               this._isDirty = false;
            }
         }
      }
      
      private function setTooltips() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.timer.progressBar.toolTip = LocaUtils.getString("rcl.tooltips.miniLayer","rcl.tooltips.miniLayer.construction.timer");
            if(_loc2_ || Boolean(this))
            {
               this.startConstruction.toolTip = LocaUtils.getString("rcl.tooltips.miniLayer","rcl.tooltips.miniLayer.construction.buildButton");
               if(_loc3_)
               {
               }
            }
            addr46:
            §§push(LocaUtils);
            §§push("rcl.goods.goodname");
            §§push("rcl.goods.goodname.");
            if(_loc2_)
            {
               §§push(§§pop() + this._constructionData.assetGfxId);
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(!(_loc3_ && _loc1_))
            {
               §§push(§§pop());
            }
            var _loc1_:* = §§pop();
            if(_loc2_)
            {
               if(this._constructionData.materialAvailable)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(this.materialImage);
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§pop().icon);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop().toolTip = _loc1_;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr147);
                     }
                     §§goto(addr115);
                  }
               }
               else
               {
                  §§push(this.materialImage);
               }
               addr115:
               §§push(this._constructionData.amountOwned + "/");
               if(!_loc3_)
               {
                  §§push(§§pop() + this._constructionData.amountNeeded);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§pop() + " ");
                     if(_loc2_)
                     {
                        §§push(§§pop() + _loc1_);
                     }
                  }
               }
               §§pop().toolTip = §§pop();
               addr147:
               return;
               §§push(§§pop().icon);
            }
            §§goto(addr147);
         }
         this.ddButton.toolTip = LocaUtils.getString("rcl.tooltips.miniLayer","rcl.tooltips.miniLayer.construction.instant");
         §§goto(addr46);
      }
      
      public function setData(param1:ConstructionMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._isDirty = true;
            if(!(_loc2_ && _loc2_))
            {
               this._constructionData = param1;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function setTapes() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.timerComponent);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().rightTape.setStyle("top",20);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.timerComponent);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr81);
               }
               addr79:
               addr81:
               §§pop().leftTape.setStyle("bottom",10);
               return;
               §§push(this.timerComponent);
            }
            §§pop().rightTape.setStyle("bottom",20);
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr81);
         }
         §§push(this.timerComponent);
         if(!_loc2_)
         {
            §§pop().leftTape.setStyle("top",10);
            if(_loc1_ || _loc1_)
            {
               §§goto(addr79);
            }
         }
         §§goto(addr81);
      }
      
      private function setNeeds() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialNeedVo = new ResidentialNeedVo(this._constructionData.assetLibName,this._constructionData.assetImageName,this._constructionData.materialAvailable,false);
         if(!_loc2_)
         {
            if(this._constructionData.materialAvailable)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§push(this.materialImage);
                  if(!_loc2_)
                  {
                     §§push("active");
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop().styleName = §§pop();
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr88);
                  }
                  else
                  {
                     addr80:
                     §§push("normal");
                  }
                  §§pop().styleName = §§pop();
                  if(_loc3_)
                  {
                     addr84:
                     §§push(this.materialImage);
                  }
                  §§goto(addr88);
               }
            }
            else
            {
               §§push(this.materialImage);
               if(!_loc2_)
               {
                  §§goto(addr80);
               }
            }
            §§pop().data = _loc1_;
            addr88:
            return;
         }
         §§goto(addr84);
      }
      
      private function _ConstructionMiniLayer_Array1_c() : Array
      {
         return [this._ConstructionMiniLayer_VGroup1_i()];
      }
      
      private function _ConstructionMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr79:
            _loc1_.id = "mainGroup";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr122);
                  }
               }
               addr106:
               this.mainGroup = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr122);
            }
            addr116:
            BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
            §§goto(addr122);
         }
         _loc1_.paddingTop = 10;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.paddingBottom = 45;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = -20;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr122:
                  return _loc1_;
               }
            }
            §§goto(addr116);
         }
         _loc1_.mxmlContent = [this._ConstructionMiniLayer_LocaLabel1_i(),this._ConstructionMiniLayer_HGroup1_i(),this._ConstructionMiniLayer_Group2_c(),this._ConstructionMiniLayer_HGroup3_c()];
         if(_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr106);
      }
      
      private function _ConstructionMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 45;
            if(_loc3_)
            {
               _loc1_.percentWidth = 85;
               if(!_loc2_)
               {
                  _loc1_.styleName = "miniLayerFlavourText";
                  if(_loc3_)
                  {
                  }
                  addr57:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr100);
            }
            this.flavourText = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            §§goto(addr100);
         }
         _loc1_.id = "flavourText";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr57);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = -40;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.top = -36;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 170;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._ConstructionMiniLayer_Group1_i(),this._ConstructionMiniLayer_StickyNoteComponent1_i()];
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "postIts";
                     if(!_loc2_)
                     {
                        §§goto(addr86);
                     }
                  }
                  addr86:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                        §§goto(addr119);
                     }
                  }
                  this.postIts = _loc1_;
                  if(_loc3_)
                  {
                     addr113:
                     BindingManager.executeBindings(this,"postIts",this.postIts);
                  }
                  §§goto(addr119);
               }
               addr119:
               return _loc1_;
            }
         }
         §§goto(addr113);
      }
      
      private function _ConstructionMiniLayer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ConstructionMiniLayer_BriskImageDynaLib1_c(),this._ConstructionMiniLayer_BriskMCDynaLib1_c(),this._ConstructionMiniLayer_VGroup2_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "materialComponent";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr86);
                     }
                  }
               }
            }
         }
         this.materialComponent = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"materialComponent",this.materialComponent);
         }
         addr86:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "paper_quadrille_small";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = -6;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr78:
                  _loc1_.document = this;
                  §§goto(addr81);
               }
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 25;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ConstructionMiniLayer_PostitHeaderComponentMultiline1_i(),this._ConstructionMiniLayer_HGroup2_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_PostitHeaderComponentMultiline1_i() : PostitHeaderComponentMultiline
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponentMultiline = new PostitHeaderComponentMultiline();
         if(_loc2_)
         {
            _loc1_.id = "materialHeader";
            if(!(_loc3_ && _loc2_))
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
               this.materialHeader = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         BindingManager.executeBindings(this,"materialHeader",this.materialHeader);
         addr64:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 20;
            if(_loc3_)
            {
               _loc1_.paddingRight = 55;
               if(_loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._ConstructionMiniLayer_LocaLabel2_i(),this._ConstructionMiniLayer_NeedItemComponent1_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "amountLabel";
            if(_loc2_)
            {
               _loc1_.maxWidth = 66;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr52);
         }
         _loc1_.setStyle("paddingTop",25);
         if(_loc2_ || _loc2_)
         {
            addr52:
            _loc1_.id = "amountLabel";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr79);
            }
            addr79:
            this.amountLabel = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr89:
               BindingManager.executeBindings(this,"amountLabel",this.amountLabel);
            }
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _ConstructionMiniLayer_NeedItemComponent1_i() : NeedItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:NeedItemComponent = new NeedItemComponent();
         if(!_loc3_)
         {
            _loc1_.id = "materialImage";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr68);
               }
               §§goto(addr58);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr58:
            this.materialImage = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"materialImage",this.materialImage);
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 240;
            if(!_loc2_)
            {
               _loc1_.height = 125;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.tapeRight = true;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.tapeLeft = true;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ConstructionMiniLayer_Array7_c);
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     addr85:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr107);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr107:
                  this.timerComponent = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  return _loc1_;
               }
            }
            _loc1_.id = "timerComponent";
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"timerComponent",this.timerComponent);
         §§goto(addr85);
      }
      
      private function _ConstructionMiniLayer_Array7_c() : Array
      {
         return [this._ConstructionMiniLayer_VGroup3_c()];
      }
      
      private function _ConstructionMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.top = -5;
               if(_loc2_ || _loc2_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr72:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._ConstructionMiniLayer_PostitHeaderComponentMultiline2_i(),this._ConstructionMiniLayer_TimerBarComponent1_i()];
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr67);
            }
            §§goto(addr72);
         }
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_PostitHeaderComponentMultiline2_i() : PostitHeaderComponentMultiline
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponentMultiline = new PostitHeaderComponentMultiline();
         if(_loc3_)
         {
            _loc1_.id = "timerHeader";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr70);
               }
            }
            _loc1_.document = this;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr64);
         }
         this.timerHeader = _loc1_;
         if(!_loc2_)
         {
            addr64:
            BindingManager.executeBindings(this,"timerHeader",this.timerHeader);
            §§goto(addr70);
         }
         addr70:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.showBoostButton = true;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr84);
         }
         _loc1_.id = "timer";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr68:
            this.timer = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               BindingManager.executeBindings(this,"timer",this.timer);
            }
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 25;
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
         }
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 6;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._ConstructionMiniLayer_Group3_c(),this._ConstructionMiniLayer_DynamicPlusButton1_i()];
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
            }
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ConstructionMiniLayer_LocaLabel3_i(),this._ConstructionMiniLayer_MultistateButton1_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _ConstructionMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 185;
            if(_loc3_)
            {
               _loc1_.height = 26;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.styleName = "blueMiniLayerText";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr62);
               }
               _loc1_.verticalCenter = "middle";
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr62:
                  _loc1_.visible = false;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr109);
               }
            }
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.id = "instantDDText";
               if(_loc2_)
               {
               }
            }
            addr104:
            this.instantDDText = _loc1_;
            if(!_loc2_)
            {
               addr109:
               BindingManager.executeBindings(this,"instantDDText",this.instantDDText);
               return _loc1_;
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr62);
            }
         }
         §§goto(addr104);
      }
      
      private function _ConstructionMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "icon_build";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.id = "startConstruction";
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr88:
               this.startConstruction = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr99);
            }
            BindingManager.executeBindings(this,"startConstruction",this.startConstruction);
            addr99:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr88);
      }
      
      private function _ConstructionMiniLayer_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_ || _loc2_)
            {
               _loc1_.useConfirmation = true;
               if(_loc3_)
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(!_loc2_)
                  {
                     _loc1_.iconLibName = "gui_resources_icons";
                     if(!_loc2_)
                     {
                        _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                        if(_loc2_)
                        {
                        }
                        addr90:
                        this.ddButton = _loc1_;
                        if(!(_loc2_ && _loc3_))
                        {
                           addr100:
                           BindingManager.executeBindings(this,"ddButton",this.ddButton);
                        }
                     }
                     _loc1_.id = "ddButton";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            addr85:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr90);
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr85);
            }
            addr106:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      public function ___ConstructionMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get amountLabel() : LocaLabel
      {
         return this._1229015684amountLabel;
      }
      
      public function set amountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1229015684amountLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1229015684amountLabel = param1;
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountLabel",_loc2_,param1));
         addr72:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1255424046ddButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ddButton",_loc2_,param1));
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
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._800887486flavourText = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr63:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._150471954instantDDText = param1;
                  if(_loc4_ && _loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"instantDDText",_loc2_,param1));
            }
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialComponent() : Group
      {
         return this._1604340842materialComponent;
      }
      
      public function set materialComponent(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1604340842materialComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         this._1604340842materialComponent = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialComponent",_loc2_,param1));
               }
            }
         }
         addr62:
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
               if(!_loc4_)
               {
                  this._1935639916materialHeader = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialHeader",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialImage() : NeedItemComponent
      {
         return this._1169656716materialImage;
      }
      
      public function set materialImage(param1:NeedItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1169656716materialImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1169656716materialImage = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialImage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get postIts() : HGroup
      {
         return this._391232536postIts;
      }
      
      public function set postIts(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._391232536postIts;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._391232536postIts = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"postIts",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get startConstruction() : MultistateButton
      {
         return this._1182751149startConstruction;
      }
      
      public function set startConstruction(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1182751149startConstruction;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1182751149startConstruction = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startConstruction",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timer() : TimerBarComponent
      {
         return this._110364485timer;
      }
      
      public function set timer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._110364485timer;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._110364485timer = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timer",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timerComponent() : StickyNoteComponent
      {
         return this._500208440timerComponent;
      }
      
      public function set timerComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._500208440timerComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._500208440timerComponent = param1;
         if(_loc3_)
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get timerHeader() : PostitHeaderComponentMultiline
      {
         return this._707097038timerHeader;
      }
      
      public function set timerHeader(param1:PostitHeaderComponentMultiline) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._707097038timerHeader;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._707097038timerHeader = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerHeader",_loc2_,param1));
               }
            }
         }
      }
   }
}

