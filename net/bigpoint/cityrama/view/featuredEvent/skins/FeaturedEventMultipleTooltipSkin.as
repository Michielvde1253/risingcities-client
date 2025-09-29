package net.bigpoint.cityrama.view.featuredEvent.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventMultipleItemRenderer;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventTooltip;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FeaturedEventMultipleTooltipSkin extends SparkSkin
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _1977189542headerIcon:BriskImageDynaLib;
      
      private var _1924725208multipleEventList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FeaturedEventTooltip;
      
      public function FeaturedEventMultipleTooltipSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
                  this.width = 250;
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.minHeight = 90;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr67);
         }
         addr67:
         this.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_Group1_c()];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               addr42:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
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
      
      private function _FeaturedEventMultipleTooltipSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr81:
               _loc1_.document = this;
            }
            §§goto(addr84);
         }
         _loc1_.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_Group2_c()];
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _FeaturedEventMultipleTooltipSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_RentCollectorBubbleComponent1_i(),this._FeaturedEventMultipleTooltipSkin_HGroup1_c(),this._FeaturedEventMultipleTooltipSkin_BriskImageDynaLib4_i(),this._FeaturedEventMultipleTooltipSkin_HGroup2_c(),this._FeaturedEventMultipleTooltipSkin_VGroup1_c()];
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.right = 0;
                  if(!_loc3_)
                  {
                     _loc1_.id = "bubble";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr78);
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr63:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  addr73:
                  this.bubble = _loc1_;
                  if(!_loc3_)
                  {
                     addr78:
                     BindingManager.executeBindings(this,"bubble",this.bubble);
                     §§goto(addr84);
                  }
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr73);
      }
      
      private function _FeaturedEventMultipleTooltipSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.left = 5;
               if(_loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr112);
               }
            }
            §§goto(addr99);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 9;
               if(!_loc3_)
               {
                  _loc1_.height = 30;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
            }
         }
         _loc1_.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_BriskImageDynaLib1_c(),this._FeaturedEventMultipleTooltipSkin_BriskImageDynaLib2_c(),this._FeaturedEventMultipleTooltipSkin_BriskImageDynaLib3_c()];
         if(!_loc3_)
         {
            addr99:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr109:
                  _loc1_.document = this;
               }
            }
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
               §§goto(addr76);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 90;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr77);
            }
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr62);
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr59:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
               if(!_loc3_)
               {
                  _loc1_.top = -6;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.left = -11;
            if(!_loc3_)
            {
               _loc1_.id = "headerIcon";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr78:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr83:
                  this.headerIcon = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr93);
               }
               addr93:
               BindingManager.executeBindings(this,"headerIcon",this.headerIcon);
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _FeaturedEventMultipleTooltipSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 32;
            if(!_loc3_)
            {
               _loc1_.top = 11;
               if(_loc3_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr68);
         }
         _loc1_.right = 30;
         if(!_loc3_)
         {
            _loc1_.height = 30;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               addr68:
               _loc1_.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_LocaLabel1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
               _loc1_.document = this;
               §§goto(addr88);
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "eventName";
            if(_loc2_)
            {
               _loc1_.maxWidth = 170;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr51);
            }
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr51);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr93);
         }
         this.header = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr93:
            BindingManager.executeBindings(this,"header",this.header);
            §§goto(addr51);
         }
         addr51:
         _loc1_.id = "header";
         if(_loc2_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 5;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 15;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.paddingTop = 50;
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._FeaturedEventMultipleTooltipSkin_List1_i(),this._FeaturedEventMultipleTooltipSkin_Group3_c()];
               §§goto(addr72);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               addr72:
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         if(!_loc1_.document)
         {
            if(_loc2_ && _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
               _loc1_.itemRenderer = this._FeaturedEventMultipleTooltipSkin_ClassFactory1_c();
               if(_loc2_)
               {
               }
            }
            §§goto(addr58);
         }
         _loc1_.setStyle("skinClass",FeaturedEventMultipleListSkin);
         if(_loc2_)
         {
            _loc1_.id = "multipleEventList";
            if(_loc2_ || Boolean(_loc1_))
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
               this.multipleEventList = _loc1_;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr90);
         }
         addr90:
         BindingManager.executeBindings(this,"multipleEventList",this.multipleEventList);
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = FeaturedEventMultipleItemRenderer;
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleTooltipSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 5;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1378241396bubble;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1378241396bubble = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1221270899header = param1;
                  if(_loc3_ && _loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerIcon() : BriskImageDynaLib
      {
         return this._1977189542headerIcon;
      }
      
      public function set headerIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1977189542headerIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1977189542headerIcon = param1;
                  if(_loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerIcon",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get multipleEventList() : List
      {
         return this._1924725208multipleEventList;
      }
      
      public function set multipleEventList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1924725208multipleEventList;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1924725208multipleEventList = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"multipleEventList",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FeaturedEventTooltip
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FeaturedEventTooltip) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || _loc3_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

