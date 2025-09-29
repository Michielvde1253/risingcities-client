package net.bigpoint.cityrama.model.featuredEvent.vo
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   
   public class FeaturedMysteryBuildingVo
   {
      private var _mysteryConfigPlayfieldItem:ConfigPlayfieldItemDTO;
      
      private var _permissionAmount:uint = 0;
      
      private var _rcStock:Number = 0;
      
      private var _availabilityTimer:TimerBarComponentVo;
      
      private var _possibleOutcome:Vector.<ConfigPlayfieldItemDTO>;
      
      public function FeaturedMysteryBuildingVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      private static function sortBuildings(param1:ConfigPlayfieldItemDTO, param2:ConfigPlayfieldItemDTO) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(isBuilding(param1));
            if(_loc3_)
            {
               §§push(§§pop());
               if(_loc3_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(!(_loc4_ && FeaturedMysteryBuildingVo))
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§pop();
                           if(!(_loc4_ && Boolean(param2)))
                           {
                              §§push(isBuilding(param2));
                              if(_loc3_)
                              {
                                 §§push(!§§pop());
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           addr75:
                           §§push(-1);
                           if(_loc3_ || FeaturedMysteryBuildingVo)
                           {
                              return §§pop();
                           }
                           §§goto(addr140);
                        }
                        §§goto(addr103);
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr75);
                        }
                        §§goto(addr140);
                     }
                     else
                     {
                        §§push(isBuilding(param1));
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr103);
                        }
                     }
                     §§goto(addr103);
                  }
                  addr100:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr103);
                     }
                     §§goto(addr128);
                  }
               }
               §§goto(addr100);
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc3_ || FeaturedMysteryBuildingVo)
               {
               }
            }
            §§goto(addr103);
         }
         §§push(1);
         if(_loc3_)
         {
            addr140:
            return §§pop();
         }
         addr103:
         §§pop();
         if(!(_loc4_ && FeaturedMysteryBuildingVo))
         {
            §§push(isBuilding(param2));
            if(_loc3_ || _loc3_)
            {
               addr128:
               §§push(§§pop());
            }
         }
         return 0;
      }
      
      private static function isBuilding(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(param1.tags.indexOf(ServerTagConstants.BUILDING) == -1);
         if(_loc2_ || FeaturedMysteryBuildingVo)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get mysteryConfigPlayfieldItem() : ConfigPlayfieldItemDTO
      {
         return this._mysteryConfigPlayfieldItem;
      }
      
      public function set mysteryConfigPlayfieldItem(param1:ConfigPlayfieldItemDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._mysteryConfigPlayfieldItem = param1;
         }
      }
      
      public function get permissionAmount() : uint
      {
         return this._permissionAmount;
      }
      
      public function set permissionAmount(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._permissionAmount = param1;
         }
      }
      
      public function get rcStock() : Number
      {
         return this._rcStock;
      }
      
      public function set rcStock(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._rcStock = param1;
         }
      }
      
      public function get availabilityTimer() : TimerBarComponentVo
      {
         return this._availabilityTimer;
      }
      
      public function set availabilityTimer(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._availabilityTimer = param1;
         }
      }
      
      public function get seasonGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.mysteryConfigPlayfieldItem)
            {
               if(_loc2_)
               {
               }
            }
            return null;
         }
         §§push(§§findproperty(BriskDynaVo));
         §§push("gui_popups_architect_featured");
         §§push("mystery_season_");
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() + this.mysteryConfigPlayfieldItem.gfxId);
         }
         return new §§pop().BriskDynaVo(§§pop(),§§pop());
      }
      
      public function set possibleOutcome(param1:Vector.<ConfigPlayfieldItemDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._possibleOutcome = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr41);
         }
         this._possibleOutcome.sort(sortBuildings);
         addr41:
      }
      
      public function get permissionPrice() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this.mysteryConfigPlayfieldItem)
            {
               if(_loc1_)
               {
               }
            }
            return 0;
         }
         return Math.abs(this.mysteryConfigPlayfieldItem.baseValueForRCConstructionCost);
      }
      
      public function get possibleResult() : ArrayCollection
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigPlayfieldItemDTO = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         if(_loc6_)
         {
            if(!this._possibleOutcome)
            {
            }
            §§goto(addr62);
         }
         for each(_loc2_ in this._possibleOutcome)
         {
            if(!_loc5_)
            {
               _loc1_.addItem(_loc2_);
            }
         }
         addr62:
         return _loc1_;
      }
   }
}

