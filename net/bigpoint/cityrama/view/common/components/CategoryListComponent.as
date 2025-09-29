package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColorStroke;
   import net.bigpoint.cityrama.view.common.skins.CategoryMenuListSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.events.IndexChangeEvent;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class CategoryListComponent extends Group
   {
      private var _320749718categoryLabel:LocaLabel;
      
      private var _507950523categoryMenuList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ArrayCollection;
      
      private var _isDirty:Boolean;
      
      public function CategoryListComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.percentWidth = 100;
                  if(!(_loc2_ && _loc2_))
                  {
                     this.percentHeight = 100;
                     if(_loc1_ || _loc1_)
                     {
                     }
                  }
               }
               this.left = 0;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr110);
            }
            this.right = 0;
            if(_loc2_)
            {
            }
            §§goto(addr110);
         }
         this.mxmlContent = [this._CategoryListComponent_HGroup1_c(),this._CategoryListComponent_HGroup2_c(),this._CategoryListComponent_LocaLabel1_i(),this._CategoryListComponent_List1_i()];
         if(_loc1_ || _loc1_)
         {
            §§goto(addr110);
         }
         addr110:
         this.addEventListener("creationComplete",this.___CategoryListComponent_Group1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc2_)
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
         if(!_loc2_)
         {
            this.categoryLabel.text = LocaUtils.getString("rcl.booklayer.goodrebuy","rcl.booklayer.goodrebuy.category.capital");
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(!(_loc2_ && _loc1_))
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop();
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr73:
                        this._isDirty = false;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           this.categoryMenuList.dataProvider = this._data;
                        }
                     }
                  }
                  addr65:
                  if(§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr73);
                     }
                  }
               }
               addr57:
               §§goto(addr65);
               §§push(§§pop());
            }
            §§push(this._isDirty);
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr65);
         }
      }
      
      public function set data(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                     this._isDirty = true;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr53);
         }
         invalidateProperties();
         addr53:
      }
      
      public function set selectedIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.categoryMenuList.selectedIndex = param1;
         }
      }
      
      private function handleCategoryChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(param1);
         }
      }
      
      private function _CategoryListComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.left = 1;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.right = 1;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr90:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContent = [this._CategoryListComponent_Rect1_c()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr90);
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _CategoryListComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!_loc3_)
         {
            _loc1_.bottomLeftRadiusX = 9;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.bottomLeftRadiusY = 9;
               if(_loc2_)
               {
                  _loc1_.bottomRightRadiusX = 9;
                  if(_loc2_)
                  {
                     _loc1_.bottomRightRadiusY = 9;
                     if(_loc2_)
                     {
                     }
                     addr115:
                     _loc1_.filters = [this._CategoryListComponent_DropShadowFilter1_c()];
                     if(_loc2_)
                     {
                        addr122:
                        _loc1_.initialized(this,null);
                     }
                  }
                  _loc1_.topLeftRadiusX = 9;
                  if(_loc2_)
                  {
                     _loc1_.topLeftRadiusY = 9;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  _loc1_.topRightRadiusX = 9;
                  if(_loc2_)
                  {
                     _loc1_.topRightRadiusY = 9;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               addr86:
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.stroke = this._CategoryListComponent_SolidColorStroke1_c();
                  if(!(_loc3_ && _loc2_))
                  {
                     addr109:
                     _loc1_.fill = this._CategoryListComponent_LinearGradient1_c();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr122);
                  }
               }
               §§goto(addr115);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               §§goto(addr86);
            }
            §§goto(addr109);
         }
         return _loc1_;
      }
      
      private function _CategoryListComponent_SolidColorStroke1_c() : SolidColorStroke
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc2_)
         {
            _loc1_.color = 16777215;
            if(_loc2_)
            {
               _loc1_.alpha = 1;
               if(_loc2_)
               {
               }
            }
            §§goto(addr39);
         }
         _loc1_.weight = 1;
         addr39:
         return _loc1_;
      }
      
      private function _CategoryListComponent_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc2_)
         {
            _loc1_.rotation = 90;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         _loc1_.entries = [this._CategoryListComponent_GradientEntry1_c(),this._CategoryListComponent_GradientEntry2_c()];
         addr38:
         return _loc1_;
      }
      
      private function _CategoryListComponent_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.color = 16777215;
            if(_loc2_ || _loc3_)
            {
               _loc1_.alpha = 1;
               if(_loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.ratio = 0;
         addr49:
         return _loc1_;
      }
      
      private function _CategoryListComponent_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.color = 15790320;
            if(_loc3_)
            {
               _loc1_.alpha = 1;
               if(_loc2_)
               {
               }
               §§goto(addr45);
            }
         }
         _loc1_.ratio = 1;
         addr45:
         return _loc1_;
      }
      
      private function _CategoryListComponent_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.distance = 1;
            if(_loc2_)
            {
            }
            §§goto(addr39);
         }
         _loc1_.color = 5789784;
         addr39:
         return _loc1_;
      }
      
      private function _CategoryListComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.left = -1;
               if(_loc2_)
               {
                  _loc1_.right = -1;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr74);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._CategoryListComponent_BriskImageDynaLib1_c(),this._CategoryListComponent_BriskImageDynaLib2_c(),this._CategoryListComponent_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
               §§goto(addr74);
            }
            §§goto(addr79);
         }
         addr74:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr79:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CategoryListComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "bluebar_left";
               if(_loc3_)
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
      
      private function _CategoryListComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bluebar_middle";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CategoryListComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.dynaBmpSourceName = "bluebar_right";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr44);
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _CategoryListComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "departmentSecurityLabel";
            if(_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr110:
               BindingManager.executeBindings(this,"categoryLabel",this.categoryLabel);
            }
            §§goto(addr116);
         }
         _loc1_.maxDisplayedLines = 1;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.setStyle("paddingTop",11);
            if(!_loc3_)
            {
               _loc1_.setStyle("paddingLeft",14);
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "categoryLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr116);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr116);
         }
         this.categoryLabel = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr110);
         }
         addr116:
         return _loc1_;
      }
      
      private function _CategoryListComponent_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 5;
            if(_loc3_)
            {
               _loc1_.right = 2;
               if(!_loc2_)
               {
                  _loc1_.top = 42;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr68:
                  _loc1_.setStyle("skinClass",CategoryMenuListSkin);
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("change",this.__categoryMenuList_change);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "categoryMenuList";
                        if(_loc3_)
                        {
                        }
                        addr118:
                        this.categoryMenuList = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     §§goto(addr118);
                  }
               }
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.itemRenderer = this._CategoryListComponent_ClassFactory1_c();
                  if(_loc3_)
                  {
                     §§goto(addr68);
                  }
               }
            }
            BindingManager.executeBindings(this,"categoryMenuList",this.categoryMenuList);
         }
         return _loc1_;
      }
      
      private function _CategoryListComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = CategoryMenuListItemRenderer;
         }
         return _loc1_;
      }
      
      public function __categoryMenuList_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handleCategoryChanged(param1);
         }
      }
      
      public function ___CategoryListComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryLabel() : LocaLabel
      {
         return this._320749718categoryLabel;
      }
      
      public function set categoryLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._320749718categoryLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._320749718categoryLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryMenuList() : List
      {
         return this._507950523categoryMenuList;
      }
      
      public function set categoryMenuList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._507950523categoryMenuList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._507950523categoryMenuList = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryMenuList",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
   }
}

