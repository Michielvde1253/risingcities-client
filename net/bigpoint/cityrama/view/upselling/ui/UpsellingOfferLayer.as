package net.bigpoint.cityrama.view.upselling.ui
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MediumLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.upselling.vo.UpsellingOfferLayerVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class UpsellingOfferLayer extends MediumLayerWindow
   {
      public static const SHOW_OFFER:String = "SHOW_OFFER";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || UpsellingOfferLayer)
      {
         SHOW_OFFER = "SHOW_OFFER";
         if(_loc2_ || UpsellingOfferLayer)
         {
            _skinParts = {
               "moveArea":false,
               "sparkles":false,
               "closeButton":false,
               "controlBarGroup":false,
               "contentGroup":false,
               "titleDisplay":false,
               "characterImage":false
            };
         }
      }
      
      private var _427674644detailsButton:MultistateButton;
      
      private var _150980045discountLabel:LocaLabel;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1638751296iconGfx:BriskImageDynaLib;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _2131590956itemGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:UpsellingOfferLayerVo;
      
      private var _dataDirty:Boolean;
      
      public function UpsellingOfferLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.showSparkles = true;
                  if(_loc1_ || Boolean(this))
                  {
                     this.styleName = "upsellOffer";
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            this.characterImageBmpName = "characterOffer";
            if(_loc1_ || _loc2_)
            {
               this.characterImageLibName = "gui_popups_paperPopup";
               if(_loc1_ || _loc2_)
               {
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._UpsellingOfferLayer_Array1_c);
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr90);
         }
         this.addEventListener("creationComplete",this.___UpsellingOfferLayer_MediumLayerWindow1_creationComplete);
         addr90:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            title = LocaUtils.getString("rcl.booklayer.upsellingOffer","rcl.booklayer.upsellingOffer.title.capital");
            if(_loc2_ || Boolean(this))
            {
               §§push(this.detailsButton);
               if(_loc2_ || Boolean(param1))
               {
                  §§push(LocaUtils.getString("rcl.booklayer.upsellingOffer","rcl.booklayer.upsellingOffer.button.capital"));
                  if(!_loc3_)
                  {
                     §§pop().label = §§pop();
                     if(_loc2_)
                     {
                     }
                  }
                  addr71:
                  §§pop().toolTip = §§pop();
                  if(_loc2_)
                  {
                     TweenMax.to(this.discountLabel,0,{"glowFilter":{
                        "color":16731136,
                        "alpha":1,
                        "blurX":4,
                        "blurY":4,
                        "strength":20
                     }});
                  }
               }
               addr60:
               §§goto(addr71);
               §§push(LocaUtils.getString("rcl.booklayer.upsellingOffer","rcl.booklayer.upsellingOffer.button.tooltip"));
            }
            §§goto(addr60);
            §§push(this.detailsButton);
         }
      }
      
      public function set data(param1:UpsellingOfferLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               this._dataDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr52);
         }
         invalidateProperties();
         addr52:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:int = 0;
         if(_loc4_)
         {
            super.commitProperties();
            if(_loc4_ || Boolean(this))
            {
               if(this._dataDirty)
               {
                  if(!_loc3_)
                  {
                     this._dataDirty = false;
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(this.itemGfx);
                        §§push("rebuyPack_");
                        if(_loc4_)
                        {
                           §§push(§§pop() + this._data.packConfig.gfxId);
                           if(!_loc3_)
                           {
                              §§push(§§pop() + "_big");
                           }
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(this.flavourLabel);
                           §§push(LocaUtils);
                           §§push("rcl.booklayer.upsellingOffer");
                           §§push("rcl.booklayer.upsellingOffer.text.");
                           if(_loc4_)
                           {
                              §§push(§§pop() + this._data.locaID);
                           }
                           §§pop().text = §§pop().getString(§§pop(),§§pop());
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     addr163:
                     §§push(this.discountLabel);
                     §§push("-");
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop() + _loc1_);
                        if(_loc3_)
                        {
                        }
                        addr179:
                        §§pop().text = §§pop();
                        if(_loc4_)
                        {
                           addr182:
                           this.iconGfx.dynaBmpSourceName = "upsell_big";
                        }
                     }
                     §§goto(addr179);
                     §§push(§§pop() + "%");
                  }
                  §§push(this._data);
                  if(!_loc3_)
                  {
                     addr142:
                     §§push(§§pop().currentUpsell);
                     if(_loc4_)
                     {
                        §§push(§§pop().discount);
                        if(_loc4_ || _loc2_)
                        {
                           §§push(0);
                           if(!_loc3_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                              }
                              else
                              {
                                 this.itemGroup.visible = this.itemGroup.includeInLayout = true;
                                 if(!_loc3_)
                                 {
                                    addr139:
                                    §§push(this._data);
                                 }
                              }
                              §§goto(addr163);
                           }
                           addr152:
                           _loc1_ = §§pop() * §§pop();
                           addr151:
                           if(_loc4_)
                           {
                              §§goto(addr163);
                           }
                           §§goto(addr182);
                        }
                        addr150:
                        §§goto(addr151);
                        §§push(100);
                     }
                     §§push(§§pop().discount);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr150);
                     }
                     §§goto(addr152);
                  }
                  §§goto(addr142);
                  §§push(§§pop().currentUpsell);
               }
               return;
            }
            this.itemGroup.visible = this.itemGroup.includeInLayout = false;
            if(_loc3_ && Boolean(this))
            {
            }
         }
         §§goto(addr139);
      }
      
      private function detailsButtonClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new Event(SHOW_OFFER));
         }
      }
      
      private function _UpsellingOfferLayer_Array1_c() : Array
      {
         return [this._UpsellingOfferLayer_VGroup1_c()];
      }
      
      private function _UpsellingOfferLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._UpsellingOfferLayer_Group1_c(),this._UpsellingOfferLayer_VGroup4_c(),this._UpsellingOfferLayer_HGroup2_c()];
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr80:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr80);
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._UpsellingOfferLayer_BriskImageDynaLib1_c(),this._UpsellingOfferLayer_VGroup2_c(),this._UpsellingOfferLayer_VGroup3_c(),this._UpsellingOfferLayer_Group2_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layerGlow";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr47:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr47);
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._UpsellingOfferLayer_BriskImageDynaLib2_c()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "special_cardboard_big";
               if(_loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               addr69:
               _loc1_.mxmlContent = [this._UpsellingOfferLayer_BriskImageDynaLib3_i()];
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               §§goto(addr89);
            }
         }
         addr89:
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "";
               if(!_loc3_)
               {
                  _loc1_.id = "itemGfx";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               this.itemGfx = _loc1_;
               if(!_loc3_)
               {
                  BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.right = 0;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._UpsellingOfferLayer_BriskImageDynaLib4_i(),this._UpsellingOfferLayer_HGroup1_c()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr82:
                  this.itemGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr87);
            }
            addr72:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr87:
                  BindingManager.executeBindings(this,"itemGroup",this.itemGroup);
                  addr93:
                  return _loc1_;
               }
            }
            §§goto(addr82);
         }
         _loc1_.id = "itemGroup";
         if(_loc2_)
         {
            §§goto(addr72);
         }
         §§goto(addr82);
      }
      
      private function _UpsellingOfferLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.id = "iconGfx";
         if(!_loc2_)
         {
            §§goto(addr49);
         }
         addr49:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr70);
         }
         this.iconGfx = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"iconGfx",this.iconGfx);
         }
         addr70:
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc3_ || Boolean(this))
               {
               }
               addr106:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr114);
            }
            §§goto(addr111);
         }
         _loc1_.right = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.bottom = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               addr94:
               _loc1_.mxmlContent = [this._UpsellingOfferLayer_LocaLabel1_i()];
               if(_loc2_ && Boolean(this))
               {
               }
               addr111:
               _loc1_.document = this;
               §§goto(addr114);
            }
            addr114:
            return _loc1_;
         }
         §§goto(addr106);
      }
      
      private function _UpsellingOfferLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "whiteThirtyCenter";
            if(!_loc3_)
            {
               _loc1_.id = "discountLabel";
               if(_loc2_)
               {
               }
               §§goto(addr48);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr48);
            }
            §§goto(addr53);
         }
         BindingManager.executeBindings(this,"discountLabel",this.discountLabel);
         addr48:
         _loc1_.document = this;
         if(_loc2_)
         {
            addr53:
            this.discountLabel = _loc1_;
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr78);
               }
            }
            §§goto(addr70);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._UpsellingOfferLayer_LocaLabel2_i()];
            if(_loc2_)
            {
               addr70:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr75:
                     _loc1_.document = this;
                  }
               }
               addr78:
               return _loc1_;
            }
         }
         §§goto(addr75);
      }
      
      private function _UpsellingOfferLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc2_)
            {
               _loc1_.maxWidth = 400;
               if(_loc2_)
               {
                  _loc1_.styleName = "flavourOfferLayer";
                  if(_loc2_)
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr84);
                  }
                  §§goto(addr79);
               }
               §§goto(addr67);
            }
         }
         _loc1_.id = "flavourLabel";
         if(_loc2_ || Boolean(_loc1_))
         {
            addr67:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr79:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
            addr84:
            this.flavourLabel = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr94:
               BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
            }
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _UpsellingOfferLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._UpsellingOfferLayer_MultistateButton1_i()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr71);
         }
         addr71:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _UpsellingOfferLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.styleName = "confirm";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.width = 200;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.addEventListener("click",this.__detailsButton_click);
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.id = "detailsButton";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr97);
                  }
               }
               §§goto(addr91);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr91);
         }
         this.detailsButton = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr91:
            BindingManager.executeBindings(this,"detailsButton",this.detailsButton);
            §§goto(addr97);
         }
         addr97:
         return _loc1_;
      }
      
      public function __detailsButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.detailsButtonClickHandler(param1);
         }
      }
      
      public function ___UpsellingOfferLayer_MediumLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get detailsButton() : MultistateButton
      {
         return this._427674644detailsButton;
      }
      
      public function set detailsButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._427674644detailsButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._427674644detailsButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"detailsButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get discountLabel() : LocaLabel
      {
         return this._150980045discountLabel;
      }
      
      public function set discountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._150980045discountLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._150980045discountLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"discountLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._949820541flavourLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get iconGfx() : BriskImageDynaLib
      {
         return this._1638751296iconGfx;
      }
      
      public function set iconGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1638751296iconGfx;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1638751296iconGfx = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGfx",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr70);
                  }
               }
            }
         }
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
               if(!_loc4_)
               {
                  this._2116181862itemGfx = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGroup() : Group
      {
         return this._2131590956itemGroup;
      }
      
      public function set itemGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2131590956itemGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._2131590956itemGroup = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr58);
         }
         addr77:
      }
   }
}

