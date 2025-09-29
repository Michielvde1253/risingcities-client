package net.bigpoint.cityrama.model.cityTreasury.vo
{
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryBonusCodeVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryCashForActionVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryExternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRealCurrencyPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRentCollectorVo;
   import net.bigpoint.cityrama.model.common.vo.CategoryMenuListVo;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   
   public class CityTreasuryCategoryVo
   {
      private var _categoryMenu:CategoryMenuListVo;
      
      private var _contentVo:ICityTreasuryContentVo;
      
      private var _currentRCStock:Number = 0;
      
      private var _preSelectedPackIndex:int = 0;
      
      public function CityTreasuryCategoryVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function get skinStyle() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.contentVo);
            if(!(_loc1_ && Boolean(this)))
            {
               addr135:
               §§push(§§pop() is CityTreasuryRealCurrencyPackVo);
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§push(CityTreasuryContentComponent.TYPE_REAL_CURRENCY);
                        if(!(_loc1_ && _loc2_))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr189);
                  }
                  else
                  {
                     §§push(this.contentVo);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr81);
                  }
                  §§push(CityTreasuryContentComponent.TYPE_RENTCOLLECTOR);
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
                  §§goto(addr177);
               }
               §§push(this.contentVo);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr154);
               }
               §§goto(addr182);
            }
            §§push(§§pop() is CityTreasuryInternalPackVo);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§push(CityTreasuryContentComponent.TYPE_INTERNAL_PACK);
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr142);
               }
               §§push(this.contentVo);
               if(_loc2_)
               {
                  addr81:
                  §§push(§§pop() is CityTreasuryExternalPackVo);
                  if(_loc2_ || _loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc1_)
                        {
                           §§push(CityTreasuryContentComponent.TYPE_EXTERNAL_PACK);
                           if(!(_loc1_ && _loc2_))
                           {
                              return §§pop();
                           }
                        }
                     }
                     else
                     {
                        §§push(this.contentVo);
                        if(!_loc1_)
                        {
                           §§push(§§pop() is CityTreasuryBonusCodeVo);
                           if(_loc2_ || _loc2_)
                           {
                           }
                           addr158:
                           if(§§pop())
                           {
                              if(!_loc1_)
                              {
                                 §§push(CityTreasuryContentComponent.TYPE_CASH_FOR_ACTION);
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                              }
                              §§goto(addr189);
                           }
                           else
                           {
                              addr182:
                              §§push(this.contentVo is CityTreasuryRentCollectorVo);
                           }
                        }
                        addr154:
                        §§push(§§pop() is CityTreasuryCashForActionVo);
                        if(_loc2_)
                        {
                           §§goto(addr158);
                        }
                     }
                     §§goto(addr177);
                  }
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  return "";
               }
               §§goto(addr154);
            }
            §§goto(addr135);
         }
         §§push(CityTreasuryContentComponent.TYPE_BONUS_CODE);
         if(_loc2_)
         {
            addr142:
            return §§pop();
         }
         addr177:
         return §§pop();
      }
      
      public function get categoryMenu() : CategoryMenuListVo
      {
         return this._categoryMenu;
      }
      
      public function set categoryMenu(param1:CategoryMenuListVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._categoryMenu = param1;
         }
      }
      
      public function get contentVo() : ICityTreasuryContentVo
      {
         return this._contentVo;
      }
      
      public function set contentVo(param1:ICityTreasuryContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._contentVo = param1;
         }
      }
      
      public function get currentRCStock() : Number
      {
         return this._currentRCStock;
      }
      
      public function set currentRCStock(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._currentRCStock = param1;
         }
      }
      
      public function get preSelectedPackIndex() : int
      {
         return this._preSelectedPackIndex;
      }
      
      public function set preSelectedPackIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._preSelectedPackIndex = param1;
         }
      }
   }
}

