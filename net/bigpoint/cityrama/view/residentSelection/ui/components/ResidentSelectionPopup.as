package net.bigpoint.cityrama.view.residentSelection.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentSelectionVo;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentDetailVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.residentSelection.ui.skins.ResidentListSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class ResidentSelectionPopup extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ResidentSelectionPopup)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1246295935listGroup:HGroup;
      
      private var _311670258residentList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _residentData:ResidentSelectionVo;
      
      private var _isDirty:Boolean;
      
      public function ResidentSelectionPopup()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.styleName = "residentSelection";
                  if(_loc1_)
                  {
                  }
               }
               this.showBackButton = false;
               if(_loc1_)
               {
                  this.width = 785;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr77);
         }
         this.height = 430;
         if(!(_loc2_ && _loc1_))
         {
            addr77:
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ResidentSelectionPopup_Array1_c);
            §§goto(addr83);
         }
         addr83:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc3_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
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
      
      public function set data(param1:ResidentSelectionVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._residentData))
            {
               if(_loc3_ || _loc3_)
               {
                  this._residentData = param1;
                  if(_loc3_)
                  {
                  }
               }
               this._isDirty = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         invalidateProperties();
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:ResidentDetailVo = null;
         if(!_loc6_)
         {
            super.commitProperties();
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               §§push(Boolean(this._residentData));
               if(_loc5_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!_loc6_)
                     {
                        §§pop();
                        if(!_loc6_)
                        {
                           §§push(this._isDirty);
                           if(_loc5_)
                           {
                           }
                        }
                        addr67:
                        this.title = LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.title");
                        if(!_loc6_)
                        {
                           this.flavorText.text = LocaUtils.getString("rcl.booklayer.residentSelection","rcl.booklayer.residentSelection.flavor");
                        }
                        §§goto(addr82);
                     }
                  }
                  §§goto(addr52);
               }
               addr52:
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
                  §§goto(addr82);
               }
               addr82:
               _loc1_ = new ArrayCollection();
               for each(_loc2_ in this._residentData.residents)
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     if(_loc2_.type == this._residentData.currentResidents)
                     {
                        if(_loc6_)
                        {
                           continue;
                        }
                        _loc2_.movePossible = false;
                        if(!_loc5_)
                        {
                           continue;
                        }
                     }
                  }
                  _loc1_.addItem(_loc2_);
               }
               if(_loc5_)
               {
                  this.residentList.dataProvider = _loc1_;
               }
               return;
               §§push(§§pop());
            }
         }
         this._isDirty = false;
         if(_loc6_)
         {
         }
         §§goto(addr67);
      }
      
      private function _ResidentSelectionPopup_Array1_c() : Array
      {
         return [this._ResidentSelectionPopup_VGroup1_c()];
      }
      
      private function _ResidentSelectionPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 740;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr52:
               _loc1_.verticalAlign = "top";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._ResidentSelectionPopup_Group1_c(),this._ResidentSelectionPopup_VGroup2_c(),this._ResidentSelectionPopup_HGroup1_i()];
                  addr62:
                  if(_loc2_)
                  {
                  }
                  addr90:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr90);
                  }
               }
            }
            _loc1_.gap = -3;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  §§goto(addr52);
               }
               §§goto(addr90);
            }
            §§goto(addr62);
         }
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 700;
            if(_loc3_)
            {
               _loc1_.height = 38;
               if(_loc2_)
               {
               }
               §§goto(addr45);
            }
            §§goto(addr42);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr42:
               _loc1_.document = this;
               §§goto(addr45);
            }
         }
         addr45:
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.height = 32;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
               }
               addr46:
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ResidentSelectionPopup_LocaLabel1_i()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr46);
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr80:
               _loc1_.document = this;
               §§goto(addr83);
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.maxHeight = 32;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.id = "flavorText";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         addr84:
         this.flavorText = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.minWidth = 666;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.height = 314;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ResidentSelectionPopup_List1_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  addr90:
                  BindingManager.executeBindings(this,"listGroup",this.listGroup);
               }
            }
            _loc1_.id = "listGroup";
            if(!(_loc3_ && Boolean(_loc1_)))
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
                  §§goto(addr90);
               }
               this.listGroup = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr90);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.itemRenderer = this._ResidentSelectionPopup_ClassFactory1_c();
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.setStyle("skinClass",ResidentListSkin);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "residentList";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr96:
               BindingManager.executeBindings(this,"residentList",this.residentList);
            }
            §§goto(addr102);
         }
         this.residentList = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr96);
         }
         addr102:
         return _loc1_;
      }
      
      private function _ResidentSelectionPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = ResidentChoiceItemRenderer;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get listGroup() : HGroup
      {
         return this._1246295935listGroup;
      }
      
      public function set listGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1246295935listGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1246295935listGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listGroup",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentList() : List
      {
         return this._311670258residentList;
      }
      
      public function set residentList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._311670258residentList;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentList",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._311670258residentList = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr58);
         }
         addr77:
      }
   }
}

