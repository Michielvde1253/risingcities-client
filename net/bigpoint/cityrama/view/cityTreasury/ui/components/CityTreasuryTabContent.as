package net.bigpoint.cityrama.view.cityTreasury.ui.components
{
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
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryCategoryVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryTabVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryBonusCodeVo;
   import net.bigpoint.cityrama.view.common.components.CategoryListComponent;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.events.IndexChangeEvent;
   
   public class CityTreasuryTabContent extends Group
   {
      private var _426022781categoryMenu:CategoryListComponent;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _908635023leftLayerContent:Group;
      
      private var _66491520mainContent:CityTreasuryContentComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CityTreasuryTabVo;
      
      private var _isDirty:Boolean;
      
      private var _currentSelectedCategoryIndex:int = -1;
      
      private var _currentSelectedPackIndex:int = -1;
      
      public function CityTreasuryTabContent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               this.top = -24;
               addr56:
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         this.percentWidth = 100;
         if(_loc2_)
         {
            this.percentHeight = 100;
            if(_loc1_)
            {
            }
            addr73:
            this.left = -2;
            if(_loc2_ || _loc1_)
            {
               §§goto(addr83);
            }
            addr83:
            this.mxmlContent = [this._CityTreasuryTabContent_VGroup1_c()];
            return;
         }
         this.bottom = 3;
         if(_loc2_)
         {
         }
         §§goto(addr56);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               §§push(Boolean(this._data));
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr81);
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     this._isDirty = false;
                     if(!_loc2_)
                     {
                        §§push(this.categoryMenu);
                        if(!_loc2_)
                        {
                           §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleCategoryChanged);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.mainContent);
                              if(!_loc2_)
                              {
                                 §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handlePackChanged);
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr202);
                              }
                              §§goto(addr204);
                           }
                        }
                        §§goto(addr161);
                     }
                     §§goto(addr81);
                  }
                  §§goto(addr186);
               }
               addr81:
               this.flavourText.text = this._data.flavourText;
               if(_loc2_)
               {
               }
               addr111:
               this._currentSelectedCategoryIndex = this._data.categoryToOpen;
               if(_loc1_)
               {
               }
               §§goto(addr124);
            }
            addr118:
            if(this._currentSelectedPackIndex == -1)
            {
               if(!_loc2_)
               {
                  addr124:
                  this._currentSelectedPackIndex = this._data.packToSelect;
                  if(!_loc2_)
                  {
                     addr131:
                     §§push(this.categoryMenu);
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleCategoryChanged);
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(this.categoryMenu);
                           if(_loc1_ || _loc2_)
                           {
                              addr161:
                              §§pop().data = this._data.categoryMenuList;
                              if(_loc1_ || Boolean(this))
                              {
                                 §§push(this.categoryMenu);
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr216:
                              this.handleCategoryChanged();
                           }
                           addr195:
                           §§pop().addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleCategoryListReady);
                           if(_loc1_)
                           {
                              addr204:
                              this.mainContent.addEventListener(IndexChangeEvent.CHANGE,this.handlePackChanged);
                              addr202:
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr216);
                              }
                           }
                        }
                        addr186:
                        §§goto(addr195);
                        §§push(this.categoryMenu);
                     }
                     §§pop().selectedIndex = this._currentSelectedCategoryIndex;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr186);
                     }
                     §§goto(addr202);
                  }
                  return;
               }
               §§goto(addr204);
            }
            §§goto(addr131);
         }
         §§push(this._currentSelectedCategoryIndex);
         if(!_loc2_)
         {
            §§push(-1);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == §§pop())
               {
                  if(!_loc2_)
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr161);
               }
            }
         }
         §§goto(addr118);
      }
      
      private function handlePackChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               this._currentSelectedPackIndex = param1.newIndex;
            }
         }
      }
      
      private function handleCategoryListReady(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.categoryMenu);
            if(!_loc2_)
            {
               §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleCategoryListReady);
               if(_loc3_)
               {
                  §§push(this.categoryMenu);
               }
            }
            §§pop().selectedIndex = this._currentSelectedCategoryIndex;
         }
      }
      
      private function handleCategoryChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            if(param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr47:
               this._currentSelectedPackIndex = 0;
               if(!_loc4_)
               {
                  addr59:
                  §§push(this._data);
                  if(!_loc4_)
                  {
                     if(§§pop().categories[param1.oldIndex].contentVo is CityTreasuryBonusCodeVo)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           addr78:
                           §§push(this._data);
                           if(_loc3_)
                           {
                              (§§pop().categories[param1.oldIndex].contentVo as CityTreasuryBonusCodeVo).errorLabel = "";
                           }
                        }
                     }
                  }
                  §§goto(addr100);
               }
            }
            addr91:
            addr100:
            var _loc2_:CityTreasuryCategoryVo = §§pop().categories[this._currentSelectedCategoryIndex];
            if(!_loc4_)
            {
               _loc2_.preSelectedPackIndex = this._currentSelectedPackIndex;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr123);
            }
            this.mainContent.data = _loc2_;
            addr123:
            return;
            §§push(this._data);
         }
         if(param1.oldIndex != param1.newIndex)
         {
            if(_loc3_ || Boolean(param1))
            {
               this._currentSelectedCategoryIndex = param1.newIndex;
               if(!_loc4_)
               {
                  §§goto(addr47);
               }
               §§goto(addr78);
            }
            §§goto(addr59);
         }
         §§goto(addr91);
      }
      
      public function set data(param1:CityTreasuryTabVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
                  this._data = param1;
                  if(_loc2_ || _loc2_)
                  {
                     this._isDirty = true;
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      public function get currentSelectedCategoryIndex() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§goto(addr46);
         }
         §§push(this._currentSelectedCategoryIndex);
         if(!(_loc2_ && _loc1_))
         {
            return §§pop();
         }
         addr46:
         §§push(this._currentSelectedCategoryIndex);
         if(_loc1_ || _loc1_)
         {
            if(§§pop() != -1)
            {
               if(_loc1_)
               {
               }
            }
            §§push(0);
         }
         return §§pop();
      }
      
      public function get currentSelectedPackIndex() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§goto(addr44);
         }
         §§push(this._currentSelectedPackIndex);
         if(_loc1_)
         {
            addr44:
            §§push(this._currentSelectedPackIndex);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() != -1)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  §§goto(addr46);
               }
               addr46:
               return §§pop();
               return 0;
            }
         }
         §§goto(addr46);
      }
      
      public function resetIndexes() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._currentSelectedCategoryIndex = -1;
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr29);
         }
         this._currentSelectedCategoryIndex = -1;
         addr29:
      }
      
      private function _CityTreasuryTabContent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.gap = 3;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            §§goto(addr83);
         }
         _loc1_.mxmlContent = [this._CityTreasuryTabContent_VGroup2_c(),this._CityTreasuryTabContent_HGroup1_c()];
         if(!_loc2_)
         {
            addr83:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  addr93:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _CityTreasuryTabContent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr89);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 48;
               if(_loc2_)
               {
               }
            }
            §§goto(addr86);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryTabContent_LocaLabel1_i()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr86:
               _loc1_.document = this;
               §§goto(addr89);
            }
         }
         addr89:
         return _loc1_;
      }
      
      private function _CityTreasuryTabContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "twelveFlavourText";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentWidth = 80;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr89:
                  this.flavourText = _loc1_;
                  if(_loc3_ || Boolean(this))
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
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryTabContent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.gap = 2;
                  if(!_loc2_)
                  {
                     _loc1_.verticalAlign = "top";
                     if(_loc3_)
                     {
                        _loc1_.mxmlContent = [this._CityTreasuryTabContent_Group2_i(),this._CityTreasuryTabContent_CityTreasuryContentComponent1_i()];
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _CityTreasuryTabContent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 186;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.maxWidth = 186;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._CityTreasuryTabContent_DebossedBackgroundComponent1_c(),this._CityTreasuryTabContent_VGroup3_c()];
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "leftLayerContent";
                        if(_loc3_)
                        {
                        }
                     }
                     addr93:
                     BindingManager.executeBindings(this,"leftLayerContent",this.leftLayerContent);
                     §§goto(addr99);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr99:
               return _loc1_;
            }
         }
         this.leftLayerContent = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr93);
      }
      
      private function _CityTreasuryTabContent_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr46:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _CityTreasuryTabContent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.paddingLeft = 5;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.paddingRight = 5;
               if(_loc3_)
               {
                  _loc1_.paddingTop = 2;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr111:
                  _loc1_.document = this;
                  §§goto(addr114);
               }
               _loc1_.paddingBottom = 4;
               if(_loc2_)
               {
               }
               §§goto(addr114);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryTabContent_CategoryListComponent1_i()];
            if(_loc3_)
            {
            }
            addr114:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr111);
            }
         }
         §§goto(addr111);
      }
      
      private function _CityTreasuryTabContent_CategoryListComponent1_i() : CategoryListComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CategoryListComponent = new CategoryListComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 176;
            if(_loc3_)
            {
               _loc1_.height = 310;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            addr74:
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.maxHeight = 310;
         if(!_loc2_)
         {
            _loc1_.maxWidth = 176;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "categoryMenu";
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr84:
            this.categoryMenu = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"categoryMenu",this.categoryMenu);
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _CityTreasuryTabContent_CityTreasuryContentComponent1_i() : CityTreasuryContentComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CityTreasuryContentComponent = new CityTreasuryContentComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 310;
               if(!_loc2_)
               {
                  _loc1_.id = "mainContent";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr95);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
            }
            this.mainContent = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"mainContent",this.mainContent);
         addr95:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryMenu() : CategoryListComponent
      {
         return this._426022781categoryMenu;
      }
      
      public function set categoryMenu(param1:CategoryListComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._426022781categoryMenu;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._426022781categoryMenu = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryMenu",_loc2_,param1));
                  }
               }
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
               if(_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get leftLayerContent() : Group
      {
         return this._908635023leftLayerContent;
      }
      
      public function set leftLayerContent(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._908635023leftLayerContent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftLayerContent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._908635023leftLayerContent = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainContent() : CityTreasuryContentComponent
      {
         return this._66491520mainContent;
      }
      
      public function set mainContent(param1:CityTreasuryContentComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._66491520mainContent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._66491520mainContent = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainContent",_loc2_,param1));
         addr67:
      }
   }
}

