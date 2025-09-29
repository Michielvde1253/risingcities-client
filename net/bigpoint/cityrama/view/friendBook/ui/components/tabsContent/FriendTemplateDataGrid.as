package net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.skins.GridSkinFriendBook4;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendADDComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBookItemRenderer;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendGIFTComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.GroupList;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class FriendTemplateDataGrid extends GroupList
   {
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function FriendTemplateDataGrid()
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
               }
               §§goto(addr81);
            }
            §§goto(addr67);
         }
         this.percentWidth = 100;
         if(_loc1_ || Boolean(this))
         {
            this.percentHeight = 100;
            if(!_loc2_)
            {
               addr67:
               this.mxmlContent = [this._FriendTemplateDataGrid_LocaLabel1_i(),this._FriendTemplateDataGrid_HGroup1_c()];
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr81);
            }
         }
         addr81:
         this.addEventListener("creationComplete",this.___FriendTemplateDataGrid_GroupList1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr42:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      private function setTooltips() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            flavorText.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteOverview_flavor");
            if(_loc2_ || _loc2_)
            {
               itemList.setStyle("tooltipScrollLeft",LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.overview.previous"));
               if(_loc2_)
               {
               }
               §§goto(addr52);
            }
         }
         itemList.setStyle("tooltipScrollRight",LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.overview.next"));
         addr52:
      }
      
      override public function set data(param1:*) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:ArrayCollection = null;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         var _loc7_:FriendVo = null;
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(!param1)
            {
            }
            §§goto(addr151);
         }
         _loc2_ = param1 as ArrayCollection;
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            §§push(int(_loc2_.length));
            if(!_loc8_)
            {
               _loc3_ = §§pop();
               if(_loc8_)
               {
               }
               §§goto(addr90);
            }
            addr60:
            §§push(§§pop());
            if(!(_loc8_ && Boolean(this)))
            {
               _loc4_ = §§pop();
               §§goto(addr85);
            }
            §§push(int(§§pop() - §§pop() % _loc4_));
            if(_loc9_)
            {
               addr85:
               if(_loc9_)
               {
                  §§push(_loc3_);
               }
               _loc5_ = §§pop();
               if(_loc9_)
               {
                  addr89:
                  _loc6_ = 0;
               }
               addr90:
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = new FriendVo({
                     "id":1,
                     "l":1,
                     "n":"",
                     "t":3,
                     "io":1,
                     "lld":123,
                     "cd":123
                  });
                  _loc7_.isEmpty = true;
                  if(_loc9_)
                  {
                     _loc2_.addItem(_loc7_);
                     if(!(_loc9_ || param1))
                     {
                        continue;
                     }
                  }
                  _loc6_++;
               }
               if(!_loc8_)
               {
                  itemList.dataProvider = _loc2_;
                  if(_loc9_)
                  {
                  }
                  §§goto(addr149);
               }
               itemList.ensureIndexIsVisible(0);
               if(_loc9_)
               {
                  addr149:
                  itemList.invalidateProperties();
                  §§goto(addr151);
               }
               addr151:
               return;
            }
            §§goto(addr89);
         }
         §§push(8);
         if(_loc9_)
         {
            §§goto(addr60);
         }
         §§goto(addr89);
      }
      
      private function _FriendTemplateDataGrid_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 700;
            if(_loc3_ && _loc2_)
            {
            }
            addr46:
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.styleName = "flavorText";
               if(_loc2_)
               {
                  addr56:
                  _loc1_.id = "flavorText";
                  if(_loc2_)
                  {
                  }
               }
               addr88:
               BindingManager.executeBindings(this,"flavorText",flavorText);
               §§goto(addr93);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr93:
                  return _loc1_;
               }
               §§goto(addr88);
            }
            flavorText = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc2_)
         {
            §§goto(addr46);
         }
         §§goto(addr56);
      }
      
      private function _FriendTemplateDataGrid_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.left = -7;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.bottom = -4;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr96);
                  }
               }
               _loc1_.gap = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._FriendTemplateDataGrid_VGroup1_c(),this._FriendTemplateDataGrid_List1_i()];
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr96);
            }
         }
         _loc1_.document = this;
         addr96:
         return _loc1_;
      }
      
      private function _FriendTemplateDataGrid_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.top = 10;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._FriendTemplateDataGrid_Group1_c(),this._FriendTemplateDataGrid_FriendADDComponent1_c(),this._FriendTemplateDataGrid_FriendGIFTComponent1_c()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr72);
               }
            }
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _FriendTemplateDataGrid_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 14;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr39);
            }
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _FriendTemplateDataGrid_FriendADDComponent1_c() : FriendADDComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendADDComponent = new FriendADDComponent();
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _FriendTemplateDataGrid_FriendGIFTComponent1_c() : FriendGIFTComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendGIFTComponent = new FriendGIFTComponent();
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDataGrid_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._FriendTemplateDataGrid_ClassFactory1_c();
            if(_loc2_)
            {
            }
            addr58:
            _loc1_.id = "itemList";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr90);
               }
               §§goto(addr85);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr85:
               itemList = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr90);
         }
         _loc1_.height = 350;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 610;
            if(_loc2_)
            {
               _loc1_.setStyle("skinClass",GridSkinFriendBook4);
               if(_loc2_ || _loc2_)
               {
               }
               addr90:
               BindingManager.executeBindings(this,"itemList",itemList);
               return _loc1_;
            }
            §§goto(addr85);
         }
         §§goto(addr58);
      }
      
      private function _FriendTemplateDataGrid_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.generator = FriendBookItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___FriendTemplateDataGrid_GroupList1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.setTooltips();
         }
      }
   }
}

