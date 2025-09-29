package net.bigpoint.cityrama.view.newsscreen.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColor;
   import mx.graphics.SolidColorStroke;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Line;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   public class NewLayerSkin extends SparkSkin implements IStateClient2
   {
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _216916822sideMenu:Group;
      
      private var _1893287094titleDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PaperPopupWindow;
      
      public function NewLayerSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               }),new State({
                  "name":"inactive",
                  "overrides":[]
               }),new State({
                  "name":"disabledWithControlBar",
                  "overrides":[]
               }),new State({
                  "name":"normalWithControlBar",
                  "overrides":[]
               }),new State({
                  "name":"inactiveWithControlBar",
                  "overrides":[]
               })];
               addr148:
               return;
               addr96:
            }
            this.width = 840;
            if(_loc2_ && Boolean(this))
            {
            }
            addr84:
            this.addEventListener("initialize",this.___NewLayerSkin_SparkSkin1_initialize);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr96);
            }
            §§goto(addr148);
         }
         this.height = 440;
         if(!_loc2_)
         {
            this.mxmlContent = [this._NewLayerSkin_HGroup1_c(),this._NewLayerSkin_Group5_i()];
            if(_loc1_ || _loc1_)
            {
               this.currentState = "normal";
               if(_loc1_ || Boolean(this))
               {
               }
            }
            §§goto(addr148);
         }
         §§goto(addr84);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr43);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(param1))
            {
               addr43:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function initializeHandler(param1:FlexEvent) : void
      {
      }
      
      private function _NewLayerSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr75);
            }
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._NewLayerSkin_Group1_c()];
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr75);
               }
            }
            addr75:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr85:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _NewLayerSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 724;
            if(_loc3_)
            {
            }
            addr72:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr80);
         }
         _loc1_.height = 403;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._NewLayerSkin_Rect1_c(),this._NewLayerSkin_Rect2_c(),this._NewLayerSkin_Line1_c(),this._NewLayerSkin_Line2_c(),this._NewLayerSkin_Line3_c(),this._NewLayerSkin_Group2_i(),this._NewLayerSkin_HGroup2_c(),this._NewLayerSkin_DynamicImageButton1_i(),this._NewLayerSkin_Group4_c()];
            if(_loc2_)
            {
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _NewLayerSkin_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.radiusX = 5;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.radiusY = 5;
         if(_loc2_ || Boolean(this))
         {
            addr68:
            _loc1_.fill = this._NewLayerSkin_SolidColor1_c();
            if(!_loc3_)
            {
               addr74:
               _loc1_.initialized(this,null);
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _NewLayerSkin_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.color = 16513263;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_Rect2_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 42;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.topLeftRadiusX = 5;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr90:
                  _loc1_.initialized(this,null);
               }
               _loc1_.topLeftRadiusY = 5;
               if(_loc2_ && Boolean(this))
               {
               }
               addr84:
               _loc1_.fill = this._NewLayerSkin_LinearGradient1_c();
               if(!_loc2_)
               {
                  §§goto(addr90);
               }
            }
            _loc1_.topRightRadiusX = 5;
            if(_loc3_ || _loc2_)
            {
               _loc1_.topRightRadiusY = 5;
               if(_loc2_)
               {
               }
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc3_)
         {
            _loc1_.rotation = 90;
            if(!_loc2_)
            {
               _loc1_.entries = [this._NewLayerSkin_GradientEntry1_c(),this._NewLayerSkin_GradientEntry2_c()];
            }
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_ || _loc2_)
         {
            _loc1_.color = 1687262;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.color = 1022926;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_Line1_c() : Line
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Line = new Line();
         if(!_loc3_)
         {
            _loc1_.xFrom = 3;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.yFrom = 1;
               if(_loc2_)
               {
                  _loc1_.xTo = 721;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               _loc1_.yTo = 1;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
         }
         _loc1_.stroke = this._NewLayerSkin_SolidColorStroke1_c();
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr74);
         }
         addr74:
         _loc1_.initialized(this,null);
         return _loc1_;
      }
      
      private function _NewLayerSkin_SolidColorStroke1_c() : SolidColorStroke
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(!_loc3_)
         {
            _loc1_.color = 2224895;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_Line2_c() : Line
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Line = new Line();
         if(_loc2_ || _loc2_)
         {
            _loc1_.xFrom = 0;
            if(!_loc3_)
            {
               _loc1_.yFrom = 40;
               if(_loc2_)
               {
                  _loc1_.xTo = 724;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr63);
               }
               _loc1_.yTo = 40;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr63);
               }
            }
         }
         _loc1_.initialized(this,null);
         addr63:
         _loc1_.stroke = this._NewLayerSkin_SolidColorStroke2_c();
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_SolidColorStroke2_c() : SolidColorStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc3_ || _loc2_)
         {
            _loc1_.color = 1424122;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_Line3_c() : Line
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Line = new Line();
         if(!_loc2_)
         {
            _loc1_.xFrom = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr80:
            _loc1_.initialized(this,null);
            §§goto(addr84);
         }
         _loc1_.yFrom = 41;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.xTo = 724;
            if(_loc3_)
            {
               _loc1_.yTo = 41;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.stroke = this._NewLayerSkin_SolidColorStroke3_c();
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr84:
               return _loc1_;
            }
         }
         §§goto(addr80);
      }
      
      private function _NewLayerSkin_SolidColorStroke3_c() : SolidColorStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc3_ || _loc3_)
         {
            _loc1_.color = 9886198;
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 42;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 6;
                     if(_loc2_)
                     {
                     }
                     addr72:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr99:
                     this.contentGroup = _loc1_;
                     if(!(_loc2_ && _loc3_))
                     {
                        addr109:
                        BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                     }
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr99);
                  }
               }
               _loc1_.maxWidth = 724;
               if(!_loc2_)
               {
                  _loc1_.id = "contentGroup";
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr72);
                  }
               }
               §§goto(addr109);
            }
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 42;
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr96);
               }
            }
            _loc1_.mxmlContent = [this._NewLayerSkin_Group3_c()];
            §§goto(addr67);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(this))
         {
            addr67:
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr96);
                  }
               }
            }
            §§goto(addr96);
         }
         addr96:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NewLayerSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.filters = [this._NewLayerSkin_DropShadowFilter1_c()];
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._NewLayerSkin_LocaLabel1_i()];
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NewLayerSkin_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!_loc2_)
         {
            _loc1_.distance = 1;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.angle = 240;
               if(_loc3_)
               {
               }
            }
            _loc1_.blurX = 1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.blurY = 1;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr69);
         }
         addr69:
         _loc1_.color = 526344;
         return _loc1_;
      }
      
      private function _NewLayerSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.minWidth = 150;
            if(!_loc3_)
            {
               _loc1_.maxWidth = 600;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr103:
                  BindingManager.executeBindings(this,"titleDisplay",this.titleDisplay);
                  §§goto(addr109);
               }
               addr93:
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr98);
               }
               §§goto(addr103);
            }
            addr56:
            _loc1_.top = 5;
            if(_loc2_ || Boolean(this))
            {
               addr66:
               _loc1_.id = "titleDisplay";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr93);
                     }
                  }
                  addr98:
                  this.titleDisplay = _loc1_;
                  if(_loc2_)
                  {
                  }
                  addr109:
                  return _loc1_;
               }
            }
            §§goto(addr103);
         }
         _loc1_.styleName = "paperTitle";
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         §§goto(addr66);
      }
      
      private function _NewLayerSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "close";
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.top = 8;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.right = 4;
            if(!_loc2_)
            {
               _loc1_.id = "closeButton";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
            addr74:
            _loc1_.document = this;
            if(_loc3_)
            {
               addr79:
               this.closeButton = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr95);
            }
            BindingManager.executeBindings(this,"closeButton",this.closeButton);
            addr95:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _NewLayerSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = -15;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = -60;
               if(_loc3_)
               {
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     addr81:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.width = 180;
            if(_loc3_)
            {
               _loc1_.height = 420;
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
            _loc1_.mxmlContent = [this._NewLayerSkin_BriskImageDynaLib1_c()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr71);
            }
         }
         return _loc1_;
      }
      
      private function _NewLayerSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_newsScreenPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "character";
               if(_loc3_)
               {
               }
               addr46:
               _loc1_.document = this;
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr46);
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _NewLayerSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 710;
            if(_loc2_)
            {
               _loc1_.width = 80;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 40;
                  if(!_loc3_)
                  {
                     _loc1_.bottom = 18;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr93:
                     _loc1_.document = this;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        addr103:
                        this.sideMenu = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                     BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
                  }
                  _loc1_.includeInLayout = false;
                  if(!_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr93);
               }
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr103);
            }
            _loc1_.id = "sideMenu";
            if(!_loc3_)
            {
               §§goto(addr81);
            }
            §§goto(addr93);
         }
         return _loc1_;
      }
      
      public function ___NewLayerSkin_SparkSkin1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.initializeHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._312699062closeButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._312699062closeButton = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._809612678contentGroup = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get sideMenu() : Group
      {
         return this._216916822sideMenu;
      }
      
      public function set sideMenu(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._216916822sideMenu;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._216916822sideMenu = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get titleDisplay() : LocaLabel
      {
         return this._1893287094titleDisplay;
      }
      
      public function set titleDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1893287094titleDisplay;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1893287094titleDisplay = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleDisplay",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PaperPopupWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PaperPopupWindow) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

