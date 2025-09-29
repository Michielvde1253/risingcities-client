package net.bigpoint.cityrama.model.assistants
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.assistants.vo.AssistVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigAssistDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityAssistProxy extends Proxy
   {
      public static const NAME:String = "CityAssistProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "CityAssistProxy";
      }
      
      private var _cityProxy:CityProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _ownedAssists:Vector.<AssistVo>;
      
      private var _initialized:Boolean = false;
      
      private var _rentCollectorActiveOnRebuild:AssistVo;
      
      public function CityAssistProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      private static function isAssistPaymentPack(param1:ConfigPaymentPackDTO) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1.type);
            if(!(_loc2_ && _loc2_))
            {
               §§push(ServerPaymentPackConst.INTERNAL);
               if(_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              §§goto(addr208);
                           }
                           §§goto(addr190);
                        }
                        addr63:
                        if(§§pop())
                        {
                           if(_loc3_ || _loc2_)
                           {
                              if(param1.assists.length > 0)
                              {
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                              }
                           }
                           §§push(param1.goods.length == 0);
                           if(!(_loc2_ && CityAssistProxy))
                           {
                              §§push(§§pop());
                              if(_loc3_)
                              {
                              }
                              §§goto(addr136);
                           }
                           addr128:
                           §§push(§§pop());
                           if(!(_loc2_ && _loc3_))
                           {
                              §§goto(addr136);
                           }
                           addr136:
                           if(§§pop())
                           {
                              if(_loc3_ || _loc2_)
                              {
                                 §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(param1.improvements.length == 0);
                                    if(_loc2_ && Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              §§goto(addr190);
                           }
                           if(§§pop())
                           {
                              if(_loc3_ || Boolean(param1))
                              {
                              }
                           }
                           addr190:
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(true);
                                 if(_loc3_ || Boolean(param1))
                                 {
                                    §§goto(addr206);
                                 }
                              }
                           }
                        }
                        §§goto(addr208);
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop();
                           if(!(_loc2_ && Boolean(param1)))
                           {
                              §§push(param1.resources.length == 0);
                              if(_loc2_)
                              {
                              }
                           }
                           §§goto(addr208);
                        }
                        addr206:
                        return §§pop();
                     }
                     §§goto(addr128);
                  }
                  §§pop();
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr208);
               }
               §§goto(addr55);
            }
            addr55:
            §§push(§§pop() == §§pop());
            if(_loc3_ || _loc3_)
            {
               §§goto(addr63);
            }
            addr208:
            if(_loc3_ || Boolean(param1))
            {
               §§push(param1.type);
            }
            return false;
            §§push(ServerPaymentPackConst.EXTERNAL);
         }
         §§push(param1.permissions.length == 0);
         if(!_loc2_)
         {
            §§goto(addr190);
         }
         §§goto(addr208);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            facade.registerProxy(new AssistViewProxy(AssistViewProxy.NAME));
            if(!_loc1_)
            {
               this._configProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
               if(_loc2_)
               {
                  this._cityProxy = CityProxy(facade.retrieveProxy(CityProxy.NAME));
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr81);
            }
            this._timerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME)) as TimerProxy;
            if(_loc2_)
            {
            }
            §§goto(addr81);
         }
         this._ownedAssists = new Vector.<AssistVo>();
         addr81:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRemove();
            if(_loc2_ || _loc2_)
            {
               facade.removeProxy(AssistViewProxy.NAME);
            }
         }
      }
      
      public function init() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this._cityProxy.city.phases)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               this._ownedAssists.push(this.createAssistVo(_loc1_));
            }
         }
         if(!(_loc5_ && Boolean(this)))
         {
            this._initialized = true;
            if(_loc4_ || Boolean(_loc2_))
            {
               sendNotification(ApplicationNotificationConstants.ASSIST_DATA_CHANGE);
               if(_loc4_ || Boolean(this))
               {
                  this.checkRentCollectorActivation();
               }
            }
         }
      }
      
      private function checkRentCollectorActivation() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:AssistVo = null;
         if(_loc3_)
         {
            if(this._rentCollectorActiveOnRebuild)
            {
               if(_loc3_)
               {
                  §§push(this.isAssistActive(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL));
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(§§pop())
                     {
                        addr114:
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_ = this.getRunningAssistByType(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(Boolean(_loc1_));
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§pop();
                                       if(_loc2_ && Boolean(this))
                                       {
                                       }
                                       sendNotification(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_ACTIVATED_LAYER);
                                       addr93:
                                    }
                                 }
                              }
                              addr85:
                              if(§§pop())
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§goto(addr93);
                                 }
                              }
                           }
                           §§goto(addr85);
                           §§push(this._rentCollectorActiveOnRebuild.endTime < _loc1_.endTime);
                        }
                     }
                     this._rentCollectorActiveOnRebuild = null;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr114);
                     }
                  }
               }
               §§goto(addr126);
            }
            else
            {
               §§push(this.isAssistActive(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL));
            }
            if(§§pop())
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr126);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_ACTIVATED_LAYER);
         addr126:
      }
      
      private function createAssistVo(param1:PhaseDTO) : AssistVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:AssistVo = new AssistVo();
         if(_loc3_ || _loc3_)
         {
            _loc2_.endTime = param1.expirationTime;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr72);
         }
         _loc2_.initTime = param1.initTime;
         if(!_loc4_)
         {
            _loc2_.configId = param1.phaseId;
            if(_loc3_ || Boolean(_loc2_))
            {
               _loc2_.config = this.getAssistConfigByPhaseId(param1.phaseId);
            }
         }
         addr72:
         return _loc2_;
      }
      
      private function getAssistConfigByPhaseId(param1:Number) : ConfigAssistDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigAssistDTO = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this._configProxy.config.assists)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               if(_loc2_.connectedPhaseId == param1)
               {
                  if(_loc6_)
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function rebuild() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._rentCollectorActiveOnRebuild = this.getRunningAssistByType(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr68);
         }
         if(!this._ownedAssists)
         {
            if(_loc1_)
            {
               this._ownedAssists = new Vector.<AssistVo>();
               if(_loc1_)
               {
               }
            }
            §§goto(addr68);
         }
         this._initialized = false;
         if(!_loc2_)
         {
            this._ownedAssists.length = 0;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         this.init();
         addr68:
      }
      
      public function isAssistActive(param1:String) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:AssistVo = this.getRunningAssistByType(param1);
         if(_loc3_)
         {
            if(_loc2_)
            {
               if(!_loc4_)
               {
                  if(_loc2_.endTime > this._timerProxy.currentTimeStamp)
                  {
                     if(!_loc4_)
                     {
                        §§push(true);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr49);
                  }
               }
            }
         }
         addr49:
         false;
         return §§pop();
      }
      
      public function getRunningAssistByType(param1:String) : AssistVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:AssistVo = null;
         for each(_loc2_ in this._ownedAssists)
         {
            if(!_loc6_)
            {
               if(_loc2_.config.type == param1)
               {
                  if(!_loc6_)
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function getAssistPaymentPacks(param1:Number) : Vector.<ConfigPaymentPackDTO>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc2_:ConfigAssistDTO = this.getConfigAssistById(param1);
         var _loc3_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         if(_loc7_ || Boolean(_loc3_))
         {
            if(!_loc2_)
            {
            }
            §§goto(addr100);
         }
         for each(_loc4_ in this._configProxy.config.paymentPacks)
         {
            if(_loc7_ || Boolean(param1))
            {
               if(!isAssistPaymentPack(_loc4_))
               {
                  continue;
               }
               if(!(_loc7_ || Boolean(this)))
               {
                  continue;
               }
            }
            if(_loc2_.id == _loc4_.assists[0].configId)
            {
               if(_loc7_)
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         addr100:
         return _loc3_;
      }
      
      public function getConfigAssistsByType(param1:String) : Vector.<ConfigAssistDTO>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigAssistDTO = null;
         var _loc2_:Vector.<ConfigAssistDTO> = new Vector.<ConfigAssistDTO>();
         for each(_loc3_ in this._configProxy.config.assists)
         {
            if(_loc7_ || Boolean(param1))
            {
               if(_loc3_.type != param1)
               {
                  continue;
               }
               if(_loc6_ && Boolean(this))
               {
                  continue;
               }
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function getConfigAssistById(param1:Number) : ConfigAssistDTO
      {
         return this._configProxy.config.assists[param1];
      }
      
      public function get initialized() : Boolean
      {
         return this._initialized;
      }
      
      public function get ownedAssists() : Vector.<AssistVo>
      {
         return this._ownedAssists;
      }
   }
}

