package net.bigpoint.cityrama.view.upselling.ui
{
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
   import net.bigpoint.cityrama.view.upselling.vo.UpsellingNotificationLayerVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class UpsellNotificationMinilayer extends MediumLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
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
      
      private var _473928780buttonCancel:MultistateButton;
      
      private var _1108005746buttonOK:MultistateButton;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1638751296iconGfx:BriskImageDynaLib;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _143560184offerLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:UpsellingNotificationLayerVo;
      
      private var _dataDirty:Boolean;
      
      public function UpsellNotificationMinilayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.styleName = "upsellOffer";
                  if(_loc2_ || _loc1_)
                  {
                  }
                  addr76:
                  this.addEventListener("creationComplete",this.___UpsellNotificationMinilayer_MediumLayerWindow1_creationComplete);
               }
            }
            §§goto(addr81);
         }
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._UpsellNotificationMinilayer_Array1_c);
         if(!_loc1_)
         {
            §§goto(addr76);
         }
         addr81:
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
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            title = LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.title.capital");
            if(!(_loc2_ && Boolean(param1)))
            {
               this.flavourLabel.text = LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.text");
               if(_loc3_ || Boolean(this))
               {
               }
               addr86:
               this.buttonOK.toolTip = LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.buttonOK.tooltip");
               addr73:
               if(!_loc2_)
               {
                  §§push(this.buttonCancel);
                  if(!_loc2_)
                  {
                     §§push(LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.buttonCancel.capital"));
                     if(_loc3_)
                     {
                        §§pop().label = §§pop();
                        if(_loc2_)
                        {
                        }
                        §§goto(addr109);
                     }
                     §§goto(addr108);
                  }
                  addr104:
                  addr108:
                  §§pop().toolTip = §§pop();
                  addr109:
                  return;
                  §§push(LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.buttonCancel.tooltip"));
               }
               §§goto(addr104);
               §§push(this.buttonCancel);
            }
         }
         §§push(this.buttonOK);
         if(_loc3_)
         {
            §§push(LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.buttonOK.capital"));
            if(_loc3_ || _loc3_)
            {
               §§pop().label = §§pop();
               if(_loc3_)
               {
                  §§goto(addr73);
               }
               §§goto(addr109);
            }
         }
         §§goto(addr86);
      }
      
      public function set data(param1:UpsellingNotificationLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc2_ || _loc3_)
               {
                  this._data = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         this._dataDirty = true;
         if(!(_loc3_ && _loc3_))
         {
            invalidateProperties();
         }
         addr69:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this._dataDirty)
               {
                  if(_loc2_)
                  {
                     this._dataDirty = false;
                     if(_loc3_)
                     {
                     }
                     addr108:
                     §§push(this.iconGfx);
                     §§push("upsell_big_");
                     if(_loc2_ || _loc3_)
                     {
                        §§push(§§pop() + _loc1_);
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                  }
               }
            }
            §§goto(addr121);
         }
         §§push(this.itemGfx);
         §§push("rebuyPack_");
         if(!_loc3_)
         {
            §§push(§§pop() + this._data.packConfig.gfxId);
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         addr62:
         §§pop().dynaBmpSourceName = §§pop();
         if(!_loc3_)
         {
            this.offerLabel.text = LocaUtils.getString("rcl.booklayer.upsellingNotification","rcl.booklayer.upsellingNotification.offer",[this._data.amount,this._data.price.toString() + this._data.currency]);
            if(!_loc3_)
            {
               _loc1_ = this._data.currentUpsell.discount * 100;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr108);
               }
            }
         }
         addr121:
         §§pop() + "_big";
      }
      
      private function buttonOK_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(Event.OPEN));
         }
      }
      
      private function buttonCancel_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            dispatchEvent(new Event(Event.CANCEL));
         }
      }
      
      private function _UpsellNotificationMinilayer_Array1_c() : Array
      {
         return [this._UpsellNotificationMinilayer_VGroup1_c()];
      }
      
      private function _UpsellNotificationMinilayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr87);
                  }
                  §§goto(addr82);
               }
            }
            _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_LocaLabel1_i(),this._UpsellNotificationMinilayer_Group1_c(),this._UpsellNotificationMinilayer_HGroup1_c(),this._UpsellNotificationMinilayer_HGroup2_c()];
            §§goto(addr57);
         }
         _loc1_.top = 20;
         if(!_loc2_)
         {
            addr57:
            if(_loc3_ || _loc2_)
            {
               addr82:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr87);
                  }
               }
            }
            §§goto(addr87);
         }
         addr87:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "flavorText";
            if(_loc3_)
            {
               _loc1_.maxWidth = 400;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.id = "flavourLabel";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                        addr89:
                        this.flavourLabel = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr94:
               BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr89);
         }
         §§goto(addr94);
      }
      
      private function _UpsellNotificationMinilayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_BriskImageDynaLib1_c(),this._UpsellNotificationMinilayer_VGroup2_c(),this._UpsellNotificationMinilayer_VGroup3_c(),this._UpsellNotificationMinilayer_BriskImageDynaLib4_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layerGlow";
               if(_loc2_ && _loc3_)
               {
               }
               addr59:
               _loc1_.bottom = -20;
               if(!_loc2_)
               {
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            _loc1_.document = this;
            addr72:
            return _loc1_;
         }
         _loc1_.top = -15;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr59);
         }
         §§goto(addr64);
      }
      
      private function _UpsellNotificationMinilayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_BriskImageDynaLib2_c()];
                  if(_loc2_)
                  {
                  }
                  addr75:
                  _loc1_.document = this;
               }
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr75);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "special_cardboard_big";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr71);
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_BriskImageDynaLib3_i()];
         if(_loc3_)
         {
            addr66:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr71);
               }
            }
            §§goto(addr71);
         }
         addr71:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "itemGfx";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr94);
               }
               addr83:
               this.itemGfx = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr83);
         }
         addr94:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr69);
            }
            _loc1_.id = "iconGfx";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr69);
               }
               §§goto(addr74);
            }
         }
         BindingManager.executeBindings(this,"iconGfx",this.iconGfx);
         addr69:
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr74:
            this.iconGfx = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_LocaLabel2_i()];
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "priceTreasury";
            if(_loc3_ || _loc2_)
            {
               _loc1_.maxWidth = 400;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                  }
                  addr79:
                  this.offerLabel = _loc1_;
                  if(_loc3_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"offerLabel",this.offerLabel);
                  }
               }
               _loc1_.id = "offerLabel";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
               §§goto(addr84);
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr90:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._UpsellNotificationMinilayer_MultistateButton1_i(),this._UpsellNotificationMinilayer_MultistateButton2_i()];
            if(_loc3_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _UpsellNotificationMinilayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.styleName = "confirm";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 120;
               if(!_loc2_)
               {
                  _loc1_.addEventListener("click",this.__buttonOK_click);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr86);
               }
            }
            §§goto(addr76);
         }
         _loc1_.id = "buttonOK";
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr76:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr81:
                     this.buttonOK = _loc1_;
                     if(!_loc2_)
                     {
                        §§goto(addr86);
                     }
                  }
                  §§goto(addr86);
               }
            }
            §§goto(addr81);
         }
         addr86:
         BindingManager.executeBindings(this,"buttonOK",this.buttonOK);
         return _loc1_;
      }
      
      public function __buttonOK_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.buttonOK_clickHandler(param1);
         }
      }
      
      private function _UpsellNotificationMinilayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.styleName = "abort";
            if(_loc3_)
            {
               _loc1_.width = 120;
               if(!_loc2_)
               {
                  _loc1_.addEventListener("click",this.__buttonCancel_click);
                  if(!_loc2_)
                  {
                     _loc1_.id = "buttonCancel";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr71:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  BindingManager.executeBindings(this,"buttonCancel",this.buttonCancel);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr71);
                  }
               }
            }
            this.buttonCancel = _loc1_;
            if(_loc3_)
            {
               §§goto(addr71);
            }
         }
         return _loc1_;
      }
      
      public function __buttonCancel_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.buttonCancel_clickHandler(param1);
         }
      }
      
      public function ___UpsellNotificationMinilayer_MediumLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonCancel() : MultistateButton
      {
         return this._473928780buttonCancel;
      }
      
      public function set buttonCancel(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._473928780buttonCancel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._473928780buttonCancel = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonCancel",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonOK() : MultistateButton
      {
         return this._1108005746buttonOK;
      }
      
      public function set buttonOK(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1108005746buttonOK;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1108005746buttonOK = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonOK",_loc2_,param1));
                  }
               }
            }
         }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._949820541flavourLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconGfx() : BriskImageDynaLib
      {
         return this._1638751296iconGfx;
      }
      
      public function set iconGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1638751296iconGfx;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1638751296iconGfx = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGfx",_loc2_,param1));
         addr77:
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2116181862itemGfx = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get offerLabel() : LocaLabel
      {
         return this._143560184offerLabel;
      }
      
      public function set offerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._143560184offerLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._143560184offerLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offerLabel",_loc2_,param1));
         addr67:
      }
   }
}

