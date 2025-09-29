package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   
   public class StatsProgressBarTraitThresholdsVo
   {
      public static const TIER_BRONZE:uint = 1;
      
      public static const TIER_GOLD:uint = 3;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         TIER_BRONZE = 1;
         if(_loc1_)
         {
         }
         §§goto(addr28);
      }
      
      public static const TIER_SILVER:uint = 2;
      
      if(_loc1_)
      {
         TIER_GOLD = 3;
      }
      addr28:
      
      private const validTiers:Vector.<uint>;
      
      private var _tier:uint;
      
      private var _thresholdScalar:Number;
      
      public function StatsProgressBarTraitThresholdsVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.validTiers = new <uint>[TIER_BRONZE,TIER_SILVER,TIER_GOLD];
            if(_loc1_)
            {
            }
            §§goto(addr47);
         }
         super();
         addr47:
      }
      
      public function get tier() : uint
      {
         return this._tier;
      }
      
      public function set tier(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._tier = param1;
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         if(this.validTiers.indexOf(param1) == -1)
         {
            if(!_loc3_)
            {
               addr40:
               §§push(§§findproperty(RamaCityError));
               §§push(this + "non valid tier ");
               if(_loc2_)
               {
                  §§push(§§pop() + param1);
               }
               throw new §§pop().RamaCityError(§§pop());
            }
         }
      }
      
      public function get localeId() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this.tier;
         if(_loc3_)
         {
            §§push(TIER_BRONZE);
            if(!_loc2_)
            {
               §§push(_loc1_);
               if(!(_loc2_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(TIER_SILVER);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§push(_loc1_);
                        if(_loc2_)
                        {
                        }
                        addr125:
                        if(§§pop() === §§pop())
                        {
                           addr126:
                           §§push(2);
                           if(!(_loc2_ && _loc2_))
                           {
                              addr134:
                           }
                        }
                        else
                        {
                           §§push(3);
                        }
                     }
                  }
                  §§goto(addr139);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr139);
               }
               else
               {
                  §§push(TIER_GOLD);
               }
               §§goto(addr126);
            }
            §§goto(addr125);
            §§push(_loc1_);
         }
         §§push(1);
         if(!_loc3_)
         {
            §§goto(addr134);
         }
         addr139:
         switch(§§pop())
         {
            case 0:
               §§push("rcl.tooltips.schoolBook.trait.bronze");
               if(_loc3_ || _loc2_)
               {
                  return §§pop();
               }
               §§goto(addr53);
               break;
            case 1:
               §§push("rcl.tooltips.schoolBook.trait.silver");
               if(!(_loc2_ && Boolean(this)))
               {
                  return §§pop();
               }
               break;
            case 2:
               §§push("rcl.tooltips.schoolBook.trait.gold");
               if(!_loc2_)
               {
                  addr53:
                  return §§pop();
               }
               break;
            default:
               §§push("");
         }
         return §§pop();
      }
      
      public function get thresholdScalar() : Number
      {
         return this._thresholdScalar;
      }
      
      public function set thresholdScalar(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._thresholdScalar = param1;
         }
      }
   }
}

