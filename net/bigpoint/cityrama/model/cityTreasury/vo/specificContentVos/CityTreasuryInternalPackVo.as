package net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.cityTreasury.vo.ICityTreasuryContentVo;
   import net.bigpoint.util.LocaUtils;
   
   public class CityTreasuryInternalPackVo implements ICityTreasuryContentVo
   {
      private var _categoryId:String;
      
      private var _packs:Vector.<CityTreasuryInternalPackItemVo>;
      
      private var _packsAsArrayCollection:ArrayCollection;
      
      public function CityTreasuryInternalPackVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      public function set packs(param1:Vector.<CityTreasuryInternalPackItemVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._packs = param1;
         }
      }
      
      public function get packs() : Vector.<CityTreasuryInternalPackItemVo>
      {
         return this._packs;
      }
      
      public function get packsAsListCollection() : ArrayCollection
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:CityTreasuryInternalPackItemVo = null;
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            if(!this._packsAsArrayCollection)
            {
               if(_loc5_ || Boolean(this))
               {
               }
               addr45:
               var _loc3_:* = this._packs;
               for each(_loc1_ in _loc3_)
               {
                  if(_loc5_ || _loc3_)
                  {
                     this._packsAsArrayCollection.addItem(_loc1_);
                  }
               }
            }
            return this._packsAsArrayCollection;
         }
         this._packsAsArrayCollection = new ArrayCollection();
         §§goto(addr45);
      }
      
      public function get packListHeader() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._categoryId);
         if(_loc2_ || _loc2_)
         {
            loop0:
            while(true)
            {
               var _loc1_:* = §§pop();
               if(_loc2_)
               {
                  §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                  if(!_loc3_)
                  {
                     §§push(_loc1_);
                     if(!(_loc3_ && _loc1_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(0);
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                           if(_loc3_ && _loc3_)
                           {
                           }
                           addr142:
                           §§push(_loc1_);
                        }
                        addr157:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.virtualcurrency.packageheader.uppercase"));
                              if(!_loc3_)
                              {
                                 return §§pop();
                              }
                              break loop0;
                           case 1:
                              §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.productionpoints.packageheader.uppercase"));
                              if(!_loc3_)
                              {
                                 return §§pop();
                              }
                              break;
                           case 2:
                              §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.educationpoints.packageheader.uppercase"));
                              if(_loc2_ || _loc1_)
                              {
                                 break loop0;
                              }
                              break;
                           default:
                              §§push(LocaUtils.getString("rcl.booklayer.goodrebuy","rcl.booklayer.goodrebuy.availableItems.capital"));
                        }
                     }
                     addr143:
                     if(§§pop() === §§pop())
                     {
                        addr144:
                        §§push(2);
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     else
                     {
                        §§push(3);
                     }
                     §§goto(addr157);
                  }
                  §§push(_loc1_);
                  if(!(_loc3_ && _loc1_))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr157);
                     }
                     else
                     {
                        §§goto(addr142);
                        §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                     }
                     §§goto(addr144);
                  }
                  §§goto(addr143);
               }
               §§push(1);
               if(_loc3_ && _loc1_)
               {
               }
               §§goto(addr157);
            }
            return §§pop();
         }
         return §§pop();
      }
      
      public function set categoryId(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._categoryId = param1;
         }
      }
   }
}

