package net.bigpoint.cityrama.model.detailViews.vo
{
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   
   public class ShopDetailViewVo
   {
      private var _gfxID:int;
      
      private var _localeId:String;
      
      private var _storageInterests:Vector.<GoodObjectVo>;
      
      private var _storeStock:Vector.<ShopStockGoodVo>;
      
      private var _buildingID:Number;
      
      private var _currentLevel:int;
      
      private var _nextLevelData:ShopDetailViewVo;
      
      private var _upgradeNextLevel:int;
      
      private var _upgradeMaxLevel:int;
      
      private var _upgradeMMPrice:Number;
      
      private var _hasEnoughDD:Boolean;
      
      private var _radiusX:int;
      
      private var _radiusY:int;
      
      private var _currentEnergy:int;
      
      private var _currentMood:int;
      
      private var _maxStock:Number;
      
      public function ShopDetailViewVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      private static function sortStorageInterests(param1:GoodObjectVo, param2:GoodObjectVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.userLevelRequired);
            if(_loc3_)
            {
               §§push(param2.userLevelRequired);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(1);
                        if(!(_loc4_ && ShopDetailViewVo))
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     §§push(param1.userLevelRequired);
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        §§push(param2.userLevelRequired);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(0);
                                 if(_loc3_)
                                 {
                                    return §§pop();
                                 }
                              }
                           }
                           else
                           {
                              §§push(param1.userLevelRequired);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr110);
               }
               addr94:
               if(§§pop() > §§pop())
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  §§goto(addr112);
               }
               addr112:
               return §§pop();
               §§push(0);
            }
            §§goto(addr94);
            §§push(param2.userLevelRequired);
         }
         §§push(-1);
         if(!(_loc4_ && Boolean(param2)))
         {
            addr110:
            return §§pop();
         }
         §§goto(addr112);
      }
      
      private static function sortStoreStock(param1:ShopStockGoodVo, param2:ShopStockGoodVo) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1.goodVo);
            if(!_loc3_)
            {
               §§goto(addr117);
            }
            §§push(§§pop().userLevelRequired);
            if(!_loc3_)
            {
               §§push(param2.goodVo);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop().userLevelRequired);
                  if(_loc4_)
                  {
                     §§goto(addr75);
                  }
                  §§goto(addr109);
               }
               §§goto(addr108);
            }
            §§goto(addr117);
         }
         §§push(-1);
         if(_loc4_)
         {
            return §§pop();
         }
         addr117:
         §§push(§§pop().userLevelRequired);
         if(_loc4_)
         {
            §§push(param2.goodVo);
            if(!_loc3_)
            {
               §§push(§§pop().userLevelRequired);
               if(!(_loc3_ && Boolean(param2)))
               {
                  if(§§pop() < §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(1);
                        if(_loc4_)
                        {
                           return §§pop();
                        }
                        addr106:
                        §§push(param2.goodVo);
                     }
                     else
                     {
                        addr101:
                        §§push(param1.goodVo);
                     }
                  }
                  else
                  {
                     §§push(param1.goodVo);
                     if(_loc3_)
                     {
                     }
                  }
                  §§push(§§pop().userLevelRequired);
                  if(_loc4_)
                  {
                     §§goto(addr106);
                  }
               }
               addr75:
               if(§§pop() == §§pop())
               {
                  if(_loc4_ || Boolean(param2))
                  {
                     §§push(0);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     §§goto(addr106);
                  }
               }
               else
               {
                  §§goto(addr101);
               }
            }
            addr109:
            addr108:
            if(§§pop() > §§pop().userLevelRequired)
            {
               if(_loc3_)
               {
               }
            }
            §§push(0);
         }
         return §§pop();
      }
      
      public function set gfxID(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._gfxID = param1;
         }
      }
      
      public function get storeStock() : Vector.<ShopStockGoodVo>
      {
         return this._storeStock;
      }
      
      public function set storeStock(param1:Vector.<ShopStockGoodVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._storeStock = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr30);
         }
         this._storeStock.sort(sortStoreStock);
         addr30:
      }
      
      public function get storageInterests() : Vector.<GoodObjectVo>
      {
         return this._storageInterests;
      }
      
      public function set storageInterests(param1:Vector.<GoodObjectVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._storageInterests = param1;
            if(!_loc3_)
            {
               this._storageInterests.sort(sortStorageInterests);
            }
         }
      }
      
      public function get buildingID() : Number
      {
         return this._buildingID;
      }
      
      public function set buildingID(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._buildingID = param1;
         }
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function get currentLevel() : int
      {
         return this._currentLevel;
      }
      
      public function set currentLevel(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._currentLevel = param1;
         }
      }
      
      public function get upgradeMaxLevel() : int
      {
         return this._upgradeMaxLevel;
      }
      
      public function get upgradeNextLevel() : int
      {
         return this._upgradeNextLevel;
      }
      
      public function get hasEnoughDD() : Boolean
      {
         return this._hasEnoughDD;
      }
      
      public function get currentEnergy() : int
      {
         return this._currentEnergy;
      }
      
      public function get currentMood() : int
      {
         return this._currentMood;
      }
      
      public function get nextLevelData() : ShopDetailViewVo
      {
         return this._nextLevelData;
      }
      
      public function set nextLevelData(param1:ShopDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._nextLevelData = param1;
         }
      }
      
      public function set localeId(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._localeId = param1;
         }
      }
      
      public function set currentEnergy(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._currentEnergy = param1;
         }
      }
      
      public function set currentMood(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._currentMood = param1;
         }
      }
      
      public function get radiusX() : int
      {
         return this._radiusX;
      }
      
      public function set radiusX(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._radiusX = param1;
         }
      }
      
      public function get radiusY() : int
      {
         return this._radiusY;
      }
      
      public function set radiusY(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._radiusY = param1;
         }
      }
      
      public function set maxStock(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._maxStock = param1;
         }
      }
      
      public function get maxStock() : Number
      {
         return this._maxStock;
      }
      
      public function set nextLevel(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._upgradeNextLevel = param1;
         }
      }
      
      public function set upgradeMaxLevel(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._upgradeMaxLevel = param1;
         }
      }
      
      public function set upgradeMMPrice(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._upgradeMMPrice = param1;
         }
      }
      
      public function set hasEnoughDD(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._hasEnoughDD = param1;
         }
      }
      
      public function get upgradeMMPrice() : Number
      {
         return this._upgradeMMPrice;
      }
   }
}

