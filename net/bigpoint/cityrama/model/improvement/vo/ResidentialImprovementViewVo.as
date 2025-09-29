package net.bigpoint.cityrama.model.improvement.vo
{
   import mx.collections.ArrayCollection;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.DropDownAmountListItemVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.residentialBook.vo.ImprovementSlotComponentVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.vo.ImprovementInventoryItemRendererVo;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.vo.ImprovementInventoryViewVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialImprovementContentComponent;
   
   public class ResidentialImprovementViewVo
   {
      private var _residentialVo:ResidentialFieldObjectVo;
      
      private var _inventoryData:ImprovementInventoryViewVo;
      
      private var _slotData:Vector.<ImprovementSlotComponentVo>;
      
      public function ResidentialImprovementViewVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      public function get residentialVo() : ResidentialFieldObjectVo
      {
         return this._residentialVo;
      }
      
      public function set residentialVo(param1:ResidentialFieldObjectVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._residentialVo = param1;
         }
      }
      
      public function getBuildingName(param1:Boolean = false) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(param1)
            {
               if(!_loc3_)
               {
                  §§push(ResourceManager.getInstance());
                  if(_loc2_)
                  {
                     §§push(§§pop().getString(String("rcl.playfielditems.name"),String("rcl.playfielditems.name." + this.residentialVo.configPlayfieldItemVo.localeId + ".capital")));
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr73);
               }
               addr61:
               addr73:
               return §§pop();
               §§push(§§pop().getString(String("rcl.playfielditems.name"),String("rcl.playfielditems.name." + this.residentialVo.configPlayfieldItemVo.localeId)));
            }
         }
         §§goto(addr61);
         §§push(ResourceManager.getInstance());
      }
      
      public function get buildingGfx() : BriskDynaVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(this.residentialVo.buildingDTO.config));
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push("FieldItem_");
         if(_loc4_)
         {
            §§push(this.residentialVo);
            if(_loc4_)
            {
               addr87:
               §§push(§§pop() + §§pop().configPlayfieldItemVo.gfxId);
               if(!(_loc3_ && _loc2_))
               {
                  addr88:
                  §§push("_level");
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(this.residentialVo);
                     }
                  }
                  §§push(§§pop() + §§pop());
               }
               §§goto(addr88);
               §§push("_big");
            }
            §§push(§§pop() + §§pop().currentLevel);
            if(_loc4_ || _loc1_)
            {
               §§goto(addr87);
            }
         }
         var _loc2_:* = §§pop();
         return new BriskDynaVo(_loc1_,_loc2_);
      }
      
      public function get sortFilterData() : ArrayCollection
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:DropDownAmountListItemVo = new DropDownAmountListItemVo();
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.sortType = ImprovementInventoryViewVo.SORT_ALL;
            if(_loc4_ || Boolean(_loc1_))
            {
               _loc2_.categoryLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.filter.all"));
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr70:
            _loc2_ = new DropDownAmountListItemVo();
            if(!(_loc3_ && Boolean(this)))
            {
               _loc2_.sortType = ImprovementInventoryViewVo.SORT_COMMON;
               if(!_loc3_)
               {
                  _loc2_.categoryLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.filter.common"));
                  if(_loc3_)
                  {
                  }
                  addr117:
                  _loc2_ = new DropDownAmountListItemVo();
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     _loc2_.sortType = ImprovementInventoryViewVo.SORT_RARE;
                     if(_loc4_)
                     {
                        _loc2_.categoryLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.filter.rare"));
                        if(!_loc3_)
                        {
                           _loc2_.categoryAmount = this.inventoryData.getAmountByType(ImprovementInventoryViewVo.SORT_RARE);
                           if(_loc3_ && Boolean(_loc2_))
                           {
                           }
                        }
                     }
                     _loc1_.addItem(_loc2_);
                  }
                  _loc2_ = new DropDownAmountListItemVo();
                  if(_loc4_)
                  {
                     _loc2_.sortType = ImprovementInventoryViewVo.SORT_EPIC;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr215:
                     _loc1_.addItem(_loc2_);
                     §§goto(addr218);
                  }
                  _loc2_.categoryLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.filter.epic"));
                  if(!_loc3_)
                  {
                     _loc2_.categoryAmount = this.inventoryData.getAmountByType(ImprovementInventoryViewVo.SORT_EPIC);
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr218:
                     _loc2_ = new DropDownAmountListItemVo();
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        _loc2_.sortType = ImprovementInventoryViewVo.SORT_LEGENDARY;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc2_.categoryLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.filter.legendary"));
                           if(!_loc3_)
                           {
                              _loc2_.categoryAmount = this.inventoryData.getAmountByType(ImprovementInventoryViewVo.SORT_LEGENDARY);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        _loc1_.addItem(_loc2_);
                     }
                     return _loc1_;
                  }
                  §§goto(addr215);
               }
            }
            _loc2_.categoryAmount = this.inventoryData.getAmountByType(ImprovementInventoryViewVo.SORT_COMMON);
            if(_loc4_ || Boolean(this))
            {
               _loc1_.addItem(_loc2_);
            }
            §§goto(addr117);
         }
         _loc2_.categoryAmount = this.inventoryData.getAmountByType(ImprovementInventoryViewVo.SORT_ALL);
         if(_loc4_)
         {
            _loc1_.addItem(_loc2_);
         }
         §§goto(addr70);
      }
      
      public function get inventoryData() : ImprovementInventoryViewVo
      {
         return this._inventoryData;
      }
      
      public function set inventoryData(param1:ImprovementInventoryViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._inventoryData = param1;
         }
      }
      
      public function get slotData() : Vector.<ImprovementSlotComponentVo>
      {
         return this._slotData;
      }
      
      public function set slotData(param1:Vector.<ImprovementSlotComponentVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._slotData = param1;
            if(_loc3_ || _loc2_)
            {
               this.slotData.sort(this.sortSlot);
            }
         }
      }
      
      private function getImprovementInventoryItemRendererVo(param1:Number, param2:String = "SORT_ALL") : ImprovementInventoryItemRendererVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ImprovementInventoryItemRendererVo = null;
         var _loc4_:int = 0;
         var _loc5_:* = this.inventoryData.getListAsArrayCollectionByType(param2);
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(!_loc7_)
               {
                  §§push(_loc3_.improvementVo);
                  if(!_loc7_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§push(_loc3_.improvementVo);
                        }
                        break;
                     }
                     continue;
                  }
                  if(§§pop().config.id == param1)
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        break;
                     }
                  }
               }
            }
            return null;
         }
         return _loc3_;
      }
      
      public function getImprovementByConfigId(param1:Number) : ImprovementVo
      {
         var _loc2_:ImprovementInventoryItemRendererVo = this.getImprovementInventoryItemRendererVo(param1);
         return _loc2_.improvementVo;
      }
      
      public function getImprovementIndex(param1:Number, param2:String = "SORT_ALL") : int
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            §§push(param2);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop() == ResidentialImprovementContentComponent.SORT_FILTER_NONE)
               {
                  if(!_loc4_)
                  {
                     §§push(ImprovementInventoryViewVo.SORT_ALL);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr58:
                     param2 = §§pop();
                  }
               }
            }
            §§goto(addr58);
            §§push(§§pop());
         }
         var _loc3_:ImprovementInventoryItemRendererVo = this.getImprovementInventoryItemRendererVo(param1,param2);
         return this.inventoryData.getListAsArrayCollectionByType(param2).getItemIndex(_loc3_) + 1;
      }
      
      private function sortSlot(param1:ImprovementSlotComponentVo, param2:ImprovementSlotComponentVo) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(param1.configSlot);
            if(!(_loc3_ && Boolean(this)))
            {
               addr103:
               §§push(§§pop().orderId);
               if(!(_loc3_ && Boolean(this)))
               {
                  addr105:
                  §§push(param1.configSlot);
                  if(_loc4_ || Boolean(this))
                  {
                     addr106:
                     §§push(§§pop().orderId);
                     if(_loc4_ || Boolean(param2))
                     {
                        if(§§pop() > §§pop())
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr119);
                        }
                        §§push(param1.configSlot);
                     }
                     if(§§pop() < §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(-1);
                           if(_loc4_ || Boolean(param1))
                           {
                              return §§pop();
                           }
                        }
                        §§goto(addr119);
                     }
                     addr119:
                     return §§pop();
                     §§push(0);
                  }
                  §§goto(addr106);
                  §§push(§§pop().orderId);
               }
               §§goto(addr105);
               §§push(param1.configSlot);
            }
            §§push(§§pop().orderId);
            if(!(_loc3_ && Boolean(param2)))
            {
               §§goto(addr103);
            }
            §§goto(addr119);
         }
         §§push(1);
         if(_loc4_ || Boolean(this))
         {
            return §§pop();
         }
         §§goto(addr103);
      }
   }
}

