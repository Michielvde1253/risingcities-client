package net.bigpoint.cityrama.model.cityWheel
{
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityWheelProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "CityWheelProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "CityWheelProxy";
      }
      
      private var _cp:CityProxy;
      
      private var _lastCollectedRewards:Vector.<RewardItemComponentVo>;
      
      public function CityWheelProxy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super(NAME);
         }
      }
      
      public function get possibleRewards() : Vector.<CityWheelRewardDTO>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            addr64:
            §§push(this.cityProxy);
            if(!_loc2_)
            {
               §§push(§§pop().city);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(§§pop().cityWheel);
                  if(!(_loc2_ && _loc1_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     return null;
                  }
                  §§goto(addr66);
               }
               addr65:
               addr66:
               return §§pop().lottery;
               §§push(§§pop().cityWheel);
            }
            §§goto(addr65);
            §§push(§§pop().city);
         }
         §§goto(addr64);
         §§push(this.cityProxy);
      }
      
      public function get drawnBuff() : ConfigCityWheelBuffDTO
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.cityProxy);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().city);
               if(_loc2_)
               {
                  §§goto(addr62);
               }
               addr61:
               addr62:
               §§push(§§pop().cityWheel);
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(this.cityProxy);
                     }
                  }
               }
               return §§pop().drawnbuff;
               §§push(§§pop().cityWheel);
            }
            §§goto(addr61);
            §§push(§§pop().city);
         }
         return null;
      }
      
      public function get drawnRewards() : Vector.<CityWheelRewardDTO>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.cityProxy);
            if(_loc1_)
            {
               §§push(§§pop().city);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr44);
               }
               addr43:
               addr44:
               §§push(§§pop().cityWheel);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§push(this.cityProxy);
                     }
                  }
               }
               return §§pop().drawnRewards;
               §§push(§§pop().cityWheel);
            }
            §§goto(addr43);
            §§push(§§pop().city);
         }
         return null;
      }
      
      public function get rewardsReadyToCollect() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            addr122:
            §§push(this.cityProxy);
            if(!(_loc1_ && _loc1_))
            {
               §§push(§§pop().city);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop().cityWheel);
                  if(!_loc1_)
                  {
                     §§push(§§pop() == null);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(!§§pop());
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr106:
                        §§push(!§§pop());
                        if(_loc2_)
                        {
                           §§goto(addr109);
                        }
                        addr118:
                        §§pop();
                        addr119:
                        §§push(this.cityProxy);
                     }
                     §§push(§§pop());
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              §§pop();
                              if(_loc1_)
                              {
                              }
                              §§goto(addr119);
                           }
                           §§goto(addr106);
                        }
                        addr109:
                        §§goto(addr110);
                     }
                     addr110:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc1_)
                        {
                        }
                     }
                     return §§pop();
                  }
                  addr89:
                  §§push(§§pop().drawnRewards == null);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr106);
                  }
                  §§goto(addr118);
               }
               addr86:
               §§push(§§pop().cityWheel);
               if(!_loc1_)
               {
                  §§goto(addr89);
               }
               addr123:
               §§goto(addr109);
               §§push(§§pop().drawnRewards.length > 0);
            }
            §§goto(addr123);
            §§push(§§pop().city.cityWheel);
         }
         §§push(this.cityProxy);
         if(_loc2_ || _loc2_)
         {
            §§push(§§pop().city);
            if(_loc2_ || _loc1_)
            {
               §§goto(addr86);
            }
         }
         §§goto(addr122);
      }
      
      private function get cityProxy() : CityProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this._cp);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._cp = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._cp;
         return §§pop();
      }
      
      public function get lastCollectedRewards() : Vector.<RewardItemComponentVo>
      {
         return this._lastCollectedRewards;
      }
      
      public function set lastCollectedRewards(param1:Vector.<RewardItemComponentVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._lastCollectedRewards = param1;
         }
      }
   }
}

