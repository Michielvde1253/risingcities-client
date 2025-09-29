package net.bigpoint.cityrama.model.emergencyTV
{
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyTV.vo.EmergencyTVVo;
   import net.bigpoint.cityrama.model.emergencyTV.vo.TVShowVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EmergencyTVProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EmergencyTVProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "EmergencyTVProxy";
      }
      
      public function EmergencyTVProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      public static function getEmergencyTVVo(param1:Number = 0, param2:String = "", param3:Number = 0, param4:String = "NONE", param5:Number = 0) : EmergencyTVVo
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:EmergencyTVVo = null;
         if(_loc8_ || Boolean(param1))
         {
            §§push(param1);
            if(!(_loc7_ && EmergencyTVProxy))
            {
               §§push(0);
               if(_loc8_)
               {
                  addr64:
                  §§push(§§pop() == §§pop());
                  if(!(_loc7_ && EmergencyTVProxy))
                  {
                     §§push(!§§pop());
                     if(_loc8_ || Boolean(param2))
                     {
                        if(§§pop())
                        {
                           if(!_loc7_)
                           {
                              §§pop();
                              if(_loc7_)
                              {
                              }
                              addr65:
                              _loc6_ = new EmergencyTVVo(true);
                              _loc6_.affectedBuildingId = param5;
                              if(!(_loc7_ && Boolean(param2)))
                              {
                                 §§push(param4);
                                 if(_loc8_)
                                 {
                                    addr157:
                                    §§push(TVShowVo.START);
                                    if(!_loc7_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc8_ || Boolean(param2))
                                          {
                                             _loc6_.newsText = ResourceManager.getInstance().getString(String("rcl.emergencies.tv"),String("rcl.emergencies.tv.start." + param1));
                                             if(!_loc8_)
                                             {
                                                addr138:
                                                _loc6_.newsText = ResourceManager.getInstance().getString(String("rcl.emergencies.tv"),String("rcl.emergencies.tv.fail." + param1));
                                                if(_loc7_)
                                                {
                                                }
                                             }
                                          }
                                          addr204:
                                          return _loc6_;
                                          addr199:
                                       }
                                       else
                                       {
                                          §§push(param4);
                                          if(_loc7_ && Boolean(param2))
                                          {
                                          }
                                          addr155:
                                          §§push(TVShowVo.SUCCESS);
                                       }
                                    }
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc7_ && Boolean(param3)))
                                       {
                                          _loc6_.newsText = ResourceManager.getInstance().getString(String("rcl.emergencies.tv"),String("rcl.emergencies.tv.success." + param1));
                                          if(_loc8_ || Boolean(param1))
                                          {
                                          }
                                          §§goto(addr199);
                                       }
                                    }
                                 }
                                 §§push(TVShowVo.FAIL);
                                 if(_loc8_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc8_ || Boolean(param3))
                                       {
                                          §§goto(addr138);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr155);
                                       §§push(param4);
                                    }
                                 }
                                 §§goto(addr157);
                              }
                              _loc6_.showData = buildTVVo(param3,param2,param4);
                              §§goto(addr199);
                           }
                           addr63:
                           §§push(!§§pop());
                        }
                     }
                  }
                  if(§§pop())
                  {
                     §§goto(addr65);
                  }
                  else
                  {
                     _loc6_ = new EmergencyTVVo();
                  }
                  §§goto(addr204);
               }
               addr60:
               §§push(§§pop() == §§pop());
               if(!_loc7_)
               {
                  §§goto(addr63);
               }
               §§goto(addr64);
            }
            addr59:
            §§goto(addr60);
            §§push(0);
         }
         §§goto(addr59);
         §§push(param3);
      }
      
      private static function buildTVVo(param1:Number, param2:String, param3:String) : TVShowVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:TVShowVo = new TVShowVo(param1,param2,param3);
         _loc4_.backGroundFrameRate = 10;
         if(!(_loc5_ && EmergencyTVProxy))
         {
            _loc4_.reporterFrameRate = 10;
         }
         return _loc4_;
      }
   }
}

