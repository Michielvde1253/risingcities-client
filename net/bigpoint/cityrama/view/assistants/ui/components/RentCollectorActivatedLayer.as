package net.bigpoint.cityrama.view.assistants.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorActivatedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MediumLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class RentCollectorActivatedLayer extends MediumLayerWindow
   {
      public static const EVENT_MORE_OFFER:String = "EVENT_MORE_OFFER";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         EVENT_MORE_OFFER = "EVENT_MORE_OFFER";
         if(_loc1_ || _loc1_)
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
      
      private var _1682553352bottomText:LocaLabel;
      
      private var _647795034collectorIcon:BriskImageDynaLib;
      
      private var _111871826offerButton:MultistateButton;
      
      private var _1727590177stackIcon:BriskImageDynaLib;
      
      private var _110364485timer:TimerBarComponent;
      
      private var _1139881950topText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:RentCollectorActivatedVo;
      
      private var _dataDirty:Boolean;
      
      public function RentCollectorActivatedLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.showSparkles = true;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr50);
         }
         this.styleName = "upsellOffer";
         if(!_loc2_)
         {
            addr50:
            this.characterImageBmpName = "characterOffer";
            if(!(_loc2_ && Boolean(this)))
            {
               this.characterImageLibName = "gui_popups_paperPopup";
               if(_loc1_ || Boolean(this))
               {
                  addr77:
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._RentCollectorActivatedLayer_Array1_c);
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr90);
            }
            this.addEventListener("creationComplete",this.___RentCollectorActivatedLayer_MediumLayerWindow1_creationComplete);
            addr90:
            return;
         }
         §§goto(addr77);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr43);
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            title = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name.capital");
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr77);
         }
         §§push(this.offerButton);
         if(!(_loc3_ && _loc3_))
         {
            §§push(LocaUtils.getString("rcl.booklayer.rentCollector","rcl.booklayer.rentCollector.button.label"));
            if(!_loc3_)
            {
               §§pop().label = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  §§push(this.offerButton);
               }
               §§goto(addr77);
            }
            §§goto(addr76);
         }
         addr76:
         §§pop().toolTip = §§pop();
         addr77:
         LocaUtils.getString("rcl.booklayer.rentCollector","rcl.booklayer.rentCollector.button.tooltip");
      }
      
      public function set data(param1:RentCollectorActivatedVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr42);
         }
         this._data = param1;
         if(!_loc3_)
         {
            this._dataDirty = true;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         invalidateProperties();
         addr42:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.commitProperties();
            if(_loc3_)
            {
               §§push(this._data);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this._dataDirty);
                              if(_loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr136);
                        }
                        addr133:
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§goto(addr136);
                           }
                           §§goto(addr168);
                        }
                        else
                        {
                           §§push(this.timer);
                           if(_loc3_)
                           {
                              §§goto(addr174);
                              §§push(180);
                           }
                        }
                        §§goto(addr136);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        this._dataDirty = false;
                        if(_loc3_ || Boolean(this))
                        {
                           this.topText.text = this._data.topText;
                           if(_loc3_ || _loc3_)
                           {
                              this.bottomText.text = this._data.bottomText;
                              if(_loc2_)
                              {
                              }
                           }
                           addr136:
                           §§push(this.timer);
                           if(_loc3_ || _loc3_)
                           {
                              §§push(280);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§pop().width = §§pop();
                                 if(_loc3_ || _loc3_)
                                 {
                                    addr168:
                                 }
                                 addr182:
                                 §§push(this.timer);
                              }
                              else
                              {
                                 addr174:
                                 §§pop().width = §§pop();
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§goto(addr182);
                                 }
                              }
                              §§goto(addr188);
                           }
                           §§pop().data = this._data.timerVo;
                           §§goto(addr188);
                        }
                        addr115:
                        var _loc1_:*;
                        this.stackIcon.visible = _loc1_ = this._data.stacked;
                        this.stackIcon.includeInLayout = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr188:
                  return;
               }
               addr132:
               §§goto(addr133);
               §§push(§§pop().stacked);
            }
            this.collectorIcon.briskDynaVo = this._data.collectorIcon;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr115);
            }
            §§goto(addr182);
         }
         §§goto(addr132);
         §§push(this._data);
      }
      
      private function handleOfferButtonClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            dispatchEvent(new Event(EVENT_MORE_OFFER,true,true));
         }
      }
      
      private function _RentCollectorActivatedLayer_Array1_c() : Array
      {
         return [this._RentCollectorActivatedLayer_BriskImageDynaLib1_c(),this._RentCollectorActivatedLayer_VGroup1_c()];
      }
      
      private function _RentCollectorActivatedLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layerGlow";
               if(_loc2_)
               {
               }
               addr78:
               _loc1_.top = 40;
               if(_loc2_)
               {
                  addr83:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr96);
               }
               §§goto(addr93);
            }
         }
         _loc1_.height = 180;
         if(_loc2_)
         {
            _loc1_.width = 230;
            if(_loc2_)
            {
               _loc1_.maintainAspectRation = true;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
            addr93:
            _loc1_.document = this;
            addr96:
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ && _loc2_)
         {
         }
         §§goto(addr78);
      }
      
      private function _RentCollectorActivatedLayer_VGroup1_c() : VGroup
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
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._RentCollectorActivatedLayer_VGroup2_c(),this._RentCollectorActivatedLayer_Group1_c(),this._RentCollectorActivatedLayer_VGroup3_c(),this._RentCollectorActivatedLayer_MultistateButton1_i()];
               §§goto(addr62);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "top";
            if(!_loc2_)
            {
               _loc1_.paddingTop = 6;
               if(_loc3_)
               {
                  addr62:
                  if(!(_loc2_ && _loc3_))
                  {
                     addr87:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr100);
                  }
                  _loc1_.document = this;
                  addr100:
                  return _loc1_;
               }
            }
         }
         §§goto(addr87);
      }
      
      private function _RentCollectorActivatedLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.height = 40;
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorActivatedLayer_LocaLabel1_i()];
                  if(_loc3_)
                  {
                  }
               }
               addr79:
               return _loc1_;
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr76);
            }
         }
         §§goto(addr76);
      }
      
      private function _RentCollectorActivatedLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc2_)
            {
            }
            addr51:
            _loc1_.id = "topText";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               this.topText = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr94);
            }
            §§goto(addr88);
         }
         _loc1_.styleName = "flavourOfferLayer";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 80;
            if(_loc3_)
            {
            }
            addr88:
            BindingManager.executeBindings(this,"topText",this.topText);
            addr94:
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _RentCollectorActivatedLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 180;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._RentCollectorActivatedLayer_BriskImageDynaLib2_i(),this._RentCollectorActivatedLayer_BriskImageDynaLib3_i(),this._RentCollectorActivatedLayer_TimerBarComponent1_i()];
               if(_loc3_)
               {
               }
               addr60:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr60);
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorActivatedLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "rentCollector_big_44";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr88:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr93:
                     this.collectorIcon = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr98);
               }
            }
            _loc1_.top = 16;
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "collectorIcon";
               if(_loc3_ && _loc2_)
               {
               }
               addr98:
               BindingManager.executeBindings(this,"collectorIcon",this.collectorIcon);
               §§goto(addr104);
            }
            addr104:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr88);
         }
         §§goto(addr93);
      }
      
      private function _RentCollectorActivatedLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "icon_bigPlus";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr72:
               _loc1_.visible = false;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr87);
            }
            _loc1_.id = "stackIcon";
            if(!_loc2_)
            {
               addr87:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr104:
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr125);
                  }
               }
               this.stackIcon = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"stackIcon",this.stackIcon);
               }
               §§goto(addr125);
            }
            addr125:
            return _loc1_;
         }
         _loc1_.left = 70;
         if(_loc3_)
         {
            _loc1_.top = 6;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
               }
               §§goto(addr72);
            }
         }
         §§goto(addr104);
      }
      
      private function _RentCollectorActivatedLayer_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.showBoostButton = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 0;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr62);
            }
            _loc1_.horizontalCenter = -12;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr62:
               _loc1_.id = "timer";
               if(_loc3_ || Boolean(_loc1_))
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
                     §§goto(addr100);
                  }
               }
               this.timer = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"timer",this.timer);
         addr100:
         return _loc1_;
      }
      
      private function _RentCollectorActivatedLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            addr63:
            _loc1_.mxmlContent = [this._RentCollectorActivatedLayer_LocaLabel2_i()];
            if(!_loc3_)
            {
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr75);
         }
         _loc1_.height = 40;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr75:
               _loc1_.document = this;
               addr78:
               return _loc1_;
            }
            §§goto(addr63);
         }
         §§goto(addr70);
      }
      
      private function _RentCollectorActivatedLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 3;
            if(!_loc3_)
            {
               _loc1_.styleName = "flavourOfferLayer";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.percentWidth = 85;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "bottomText";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr88);
               }
               addr88:
               this.bottomText = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               return _loc1_;
            }
         }
         BindingManager.executeBindings(this,"bottomText",this.bottomText);
         §§goto(addr66);
      }
      
      private function _RentCollectorActivatedLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 200;
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__offerButton_click);
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "offerButton";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  this.offerButton = _loc1_;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               BindingManager.executeBindings(this,"offerButton",this.offerButton);
            }
         }
         return _loc1_;
      }
      
      public function __offerButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleOfferButtonClicked(param1);
         }
      }
      
      public function ___RentCollectorActivatedLayer_MediumLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomText() : LocaLabel
      {
         return this._1682553352bottomText;
      }
      
      public function set bottomText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1682553352bottomText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1682553352bottomText = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomText",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get collectorIcon() : BriskImageDynaLib
      {
         return this._647795034collectorIcon;
      }
      
      public function set collectorIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._647795034collectorIcon;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._647795034collectorIcon = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectorIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get offerButton() : MultistateButton
      {
         return this._111871826offerButton;
      }
      
      public function set offerButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._111871826offerButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._111871826offerButton = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offerButton",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get stackIcon() : BriskImageDynaLib
      {
         return this._1727590177stackIcon;
      }
      
      public function set stackIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1727590177stackIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1727590177stackIcon = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stackIcon",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get timer() : TimerBarComponent
      {
         return this._110364485timer;
      }
      
      public function set timer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110364485timer;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._110364485timer = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timer",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get topText() : LocaLabel
      {
         return this._1139881950topText;
      }
      
      public function set topText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1139881950topText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1139881950topText = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topText",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

