package net.bigpoint.cityrama.model.construction
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ConstructionLayerDataProxy extends Proxy
   {
      public static const NAME:String = "ConstructionLayerDataProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ConstructionLayerDataProxy)
      {
         NAME = "ConstructionLayerDataProxy";
      }
      
      private var _goodsProxy:PlayerGoodsStockProxy;
      
      private var _resourcesProxy:PlayerResourceProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _configProxy:GameConfigProxy;
      
      public function ConstructionLayerDataProxy(param1:String)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super(param1,null);
         }
      }
      
      public function CreateConstructionLayerVo(param1:BillboardObject, param2:Boolean = false) : ConstructionLayerVo
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc4_:ConstructionLayerStepVo = null;
         var _loc6_:ConfigPlayfieldItemDTO = null;
         var _loc7_:* = 0;
         var _loc8_:PhaseDTO = null;
         var _loc9_:* = false;
         var _loc10_:PhaseDTO = null;
         var _loc11_:ConfigPhaseDTO = null;
         var _loc3_:Vector.<ConstructionLayerStepVo> = new Vector.<ConstructionLayerStepVo>();
         var _loc5_:BillboardObjectVo = param1.billboardObjectVo;
         §§push(_loc5_);
         if(!_loc16_)
         {
            §§push(§§pop());
            if(!_loc16_)
            {
               if(§§pop())
               {
                  addr241:
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     §§pop();
                     if(!_loc16_)
                     {
                        addr91:
                        §§push(_loc5_.buildingDTO);
                        if(!_loc16_)
                        {
                           §§push(§§pop());
                           if(_loc17_ || param2)
                           {
                           }
                           addr124:
                           §§pop();
                           if(!_loc16_)
                           {
                              addr159:
                              §§push(_loc5_);
                              if(!_loc16_)
                              {
                                 addr132:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(!(_loc16_ && Boolean(this)))
                                 {
                                    §§push(param2);
                                    if(_loc17_)
                                    {
                                       addr177:
                                       if(§§pop())
                                       {
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             §§push(param1.billboardObjectVo);
                                             if(!(_loc16_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop().isUnderConstruction());
                                                if(_loc16_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(param1.billboardObjectVo);
                                       }
                                       addr226:
                                       _loc6_ = §§pop().configPlayfieldItemVo;
                                    }
                                    addr197:
                                    if(§§pop())
                                    {
                                       if(_loc17_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       _loc6_ = this.configProxy.getConfigPlayfieldItemById(param1.billboardObjectVo.buildingDTO.config.nextConfigId);
                                    }
                                    addr223:
                                 }
                                 addr205:
                                 §§push(param1.billboardObjectVo);
                                 if(!_loc16_)
                                 {
                                    _loc6_ = §§pop().configPlayfieldItemVo;
                                    §§goto(addr223);
                                 }
                                 else
                                 {
                                    §§goto(addr226);
                                 }
                              }
                              §§push(-1);
                              if(_loc17_ || Boolean(this))
                              {
                                 _loc7_ = §§pop();
                                 if(_loc17_)
                                 {
                                 }
                              }
                              §§goto(addr243);
                           }
                           addr242:
                           addr243:
                           for each(_loc10_ in _loc5_.activePhases)
                           {
                              for each(_loc11_ in _loc6_.constructionPhases)
                              {
                                 if(_loc17_ || Boolean(param1))
                                 {
                                    if(_loc10_.phaseId != _loc11_.phaseId)
                                    {
                                       continue;
                                    }
                                    if(!_loc16_)
                                    {
                                       §§push(_loc11_.phaseOrderId);
                                       if(_loc17_)
                                       {
                                          §§push(§§pop());
                                       }
                                       _loc7_ = §§pop();
                                    }
                                 }
                                 _loc8_ = _loc10_;
                                 if(_loc17_)
                                 {
                                    _loc9_ = true;
                                 }
                              }
                              if(!(_loc16_ && Boolean(_loc3_)))
                              {
                                 if(!_loc9_)
                                 {
                                    continue;
                                 }
                              }
                              break;
                           }
                           if(_loc17_)
                           {
                              if(!_loc6_)
                              {
                              }
                              §§goto(addr334);
                           }
                           _loc3_ = this.createStepsFromPhases(_loc6_.constructionPhases,_loc10_,_loc7_,param2);
                           addr334:
                           return new ConstructionLayerVo(_loc3_,param2,param1,this.resourcesProxy.realCurrency);
                           §§push(0);
                        }
                        §§push(Boolean(§§pop().config));
                        if(_loc17_ || Boolean(this))
                        {
                        }
                        §§goto(addr197);
                     }
                     §§push(false);
                  }
                  _loc9_ = §§pop();
                  §§goto(addr242);
               }
               §§push(§§pop());
               if(_loc17_)
               {
                  if(§§pop())
                  {
                     if(_loc17_ || param2)
                     {
                        §§pop();
                        addr108:
                        if(!_loc16_)
                        {
                           §§goto(addr91);
                           §§push(_loc5_.buildingDTO);
                        }
                        §§push(param1);
                        if(!(_loc16_ && Boolean(param1)))
                        {
                           §§push(§§pop());
                           if(!_loc16_)
                           {
                              if(§§pop())
                              {
                                 if(_loc17_)
                                 {
                                    §§goto(addr124);
                                 }
                                 §§goto(addr159);
                              }
                              §§goto(addr132);
                           }
                        }
                        §§goto(addr197);
                     }
                     §§goto(addr177);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc17_ || Boolean(this))
               {
                  §§pop();
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     §§push(Boolean(_loc5_.configPlayfieldItemVo));
                     if(_loc16_ && param2)
                     {
                     }
                     §§goto(addr177);
                  }
                  §§goto(addr205);
               }
               §§goto(addr241);
            }
            §§goto(addr159);
         }
         if(§§pop())
         {
            if(_loc17_ || param2)
            {
               §§goto(addr108);
            }
            §§goto(addr205);
         }
         §§goto(addr334);
      }
      
      private function createStepsFromPhases(param1:Vector.<ConfigPhaseDTO>, param2:PhaseDTO, param3:int, param4:Boolean) : Vector.<ConstructionLayerStepVo>
      {
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = true;
         var _loc6_:ConstructionLayerStepVo = null;
         var _loc7_:ConfigPhaseDTO = null;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:* = NaN;
         var _loc13_:ConfigOutputDTO = null;
         var _loc14_:ConfigOutputDTO = null;
         var _loc5_:Vector.<ConstructionLayerStepVo> = new Vector.<ConstructionLayerStepVo>();
         for each(_loc7_ in param1)
         {
            §§push(_loc7_.phaseType);
            if(_loc20_)
            {
               §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
               if(_loc20_ || Boolean(param2))
               {
                  §§push(§§pop() == §§pop());
                  if(_loc20_ || Boolean(param3))
                  {
                     §§push(!§§pop());
                     if(!_loc19_)
                     {
                        §§push(§§pop());
                        if(_loc20_ || Boolean(param1))
                        {
                           if(!§§pop())
                           {
                              addr179:
                              if(!(_loc19_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc20_ || Boolean(param1))
                                 {
                                    addr117:
                                    §§push(param4);
                                    if(_loc20_)
                                    {
                                       §§push(§§pop());
                                       if(_loc20_ || Boolean(param3))
                                       {
                                       }
                                       addr182:
                                       if(§§pop())
                                       {
                                          if(!(_loc19_ && Boolean(param2)))
                                          {
                                             §§pop();
                                             if(_loc19_ && Boolean(param1))
                                             {
                                             }
                                             addr208:
                                             _loc6_ = new ConstructionLayerStepVo();
                                             if(_loc20_ || Boolean(param1))
                                             {
                                                §§push(_loc7_.phaseOrderId);
                                                if(_loc20_)
                                                {
                                                   §§push(param3);
                                                   if(!_loc19_)
                                                   {
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(_loc20_)
                                                         {
                                                            if(param2)
                                                            {
                                                               addr683:
                                                               if(!(_loc19_ && Boolean(param1)))
                                                               {
                                                                  §§push(param2.initTime);
                                                                  if(_loc20_ || Boolean(param1))
                                                                  {
                                                                     §§push(0);
                                                                     if(_loc20_ || Boolean(param1))
                                                                     {
                                                                        §§push(§§pop() > §§pop());
                                                                        if(_loc20_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!(_loc19_ && Boolean(param1)))
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!(_loc19_ && Boolean(param1)))
                                                                                 {
                                                                                    §§pop();
                                                                                    if(_loc20_ || Boolean(this))
                                                                                    {
                                                                                       §§push(param2.expirationTime);
                                                                                       if(_loc20_ || Boolean(this))
                                                                                       {
                                                                                          §§push(0);
                                                                                          if(_loc19_)
                                                                                          {
                                                                                          }
                                                                                          addr338:
                                                                                          if(§§pop() <= §§pop())
                                                                                          {
                                                                                             if(!_loc19_)
                                                                                             {
                                                                                                addr341:
                                                                                                _loc6_.state = ConstructionLayerStepVo.STATE_DONE;
                                                                                                if(_loc19_)
                                                                                                {
                                                                                                }
                                                                                                addr547:
                                                                                                if(_loc7_.instantFinshOutput.length > 0)
                                                                                                {
                                                                                                   if(_loc20_)
                                                                                                   {
                                                                                                      §§push(0);
                                                                                                      if(_loc19_ && Boolean(this))
                                                                                                      {
                                                                                                      }
                                                                                                      addr684:
                                                                                                      var _loc17_:* = §§pop();
                                                                                                      addr685:
                                                                                                      var _loc18_:* = _loc7_.listEntryOutputs;
                                                                                                      loop1:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(§§hasnext(_loc18_,_loc17_));
                                                                                                         addr739:
                                                                                                         for(; §§pop(); continue loop1)
                                                                                                         {
                                                                                                            _loc13_ = §§nextvalue(_loc17_,_loc18_);
                                                                                                            if(_loc13_.outputAmount >= 0)
                                                                                                            {
                                                                                                               continue;
                                                                                                            }
                                                                                                            if(_loc20_)
                                                                                                            {
                                                                                                               _loc6_.configOutput = _loc13_;
                                                                                                               if(!_loc19_)
                                                                                                               {
                                                                                                                  if(_loc13_.goodConfig != null)
                                                                                                                  {
                                                                                                                     if(!_loc19_)
                                                                                                                     {
                                                                                                                        _loc6_.currentStock = this.goodsProxy.getCurrentStockOfGood(_loc13_.goodConfig.id);
                                                                                                                        if(_loc20_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               addr729:
                                                                                                               _loc6_.currentStock = this.resourcesProxy.getResourceAmountByConstant(_loc13_.resourceConfig.type);
                                                                                                               break loop1;
                                                                                                            }
                                                                                                            if(_loc13_.resourceConfig != null)
                                                                                                            {
                                                                                                               if(!_loc19_)
                                                                                                               {
                                                                                                                  §§goto(addr729);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr729);
                                                                                                         }
                                                                                                         break;
                                                                                                      }
                                                                                                      if(!(_loc19_ && Boolean(param1)))
                                                                                                      {
                                                                                                         _loc5_.push(_loc6_);
                                                                                                      }
                                                                                                      continue;
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             _loc6_.state = ConstructionLayerStepVo.STATE_AVAILABLE;
                                                                                             if(_loc19_ && Boolean(param1))
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          addr520:
                                                                                          §§push(Boolean(_loc7_.instantFinshOutput));
                                                                                          if(_loc19_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr547);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr387:
                                                                                       _loc6_.state = ConstructionLayerStepVo.STATE_DONE;
                                                                                       if(!_loc19_)
                                                                                       {
                                                                                          addr501:
                                                                                          _loc6_.duration = _loc7_.durationConfig.duration;
                                                                                          if(!_loc19_)
                                                                                          {
                                                                                             if(_loc7_.phaseType != ServerPhaseTypes.CREATE_PLACE_NORMAL)
                                                                                             {
                                                                                                if(!(_loc19_ && Boolean(param3)))
                                                                                                {
                                                                                                   §§goto(addr520);
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                _loc6_.instantFinishCost = 0;
                                                                                                if(_loc19_ && Boolean(param1))
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr678:
                                                                                          _loc6_.rcStock = this.resourcesProxy.realCurrency;
                                                                                       }
                                                                                    }
                                                                                    addr646:
                                                                                 }
                                                                                 addr668:
                                                                                 _loc6_.isUpgrade = param4;
                                                                                 if(!(_loc19_ && Boolean(param1)))
                                                                                 {
                                                                                    §§goto(addr678);
                                                                                 }
                                                                              }
                                                                              addr297:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc20_)
                                                                                 {
                                                                                    §§push(this.timerProxy.currentTimeStamp);
                                                                                    if(_loc20_ || Boolean(param3))
                                                                                    {
                                                                                       if(§§pop() >= param2.expirationTime)
                                                                                       {
                                                                                          if(!_loc19_)
                                                                                          {
                                                                                             _loc6_.state = ConstructionLayerStepVo.STATE_DONE;
                                                                                             if(!_loc19_)
                                                                                             {
                                                                                                addr328:
                                                                                                _loc6_.runningPhase = param2;
                                                                                                if(_loc19_)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr547);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr449:
                                                                                             _loc6_.state = ConstructionLayerStepVo.STATE_AVAILABLE;
                                                                                             if(!(_loc19_ && Boolean(this)))
                                                                                             {
                                                                                                addr479:
                                                                                                §§goto(addr501);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          _loc6_.state = ConstructionLayerStepVo.STATE_RUNNING;
                                                                                          if(!_loc19_)
                                                                                          {
                                                                                             §§goto(addr328);
                                                                                          }
                                                                                          §§goto(addr547);
                                                                                       }
                                                                                       §§goto(addr341);
                                                                                    }
                                                                                    §§goto(addr520);
                                                                                 }
                                                                                 addr490:
                                                                                 _loc6_.state = ConstructionLayerStepVo.STATE_UNAVAILABLE;
                                                                                 if(!(_loc19_ && Boolean(param3)))
                                                                                 {
                                                                                    §§goto(addr501);
                                                                                 }
                                                                                 §§goto(addr341);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(_loc7_.durationConfig.duration);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr429:
                                                                              if(!§§pop())
                                                                              {
                                                                                 if(_loc20_)
                                                                                 {
                                                                                    §§pop();
                                                                                    if(_loc19_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr501);
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr446:
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc20_)
                                                                              {
                                                                                 §§goto(addr449);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              _loc6_.state = ConstructionLayerStepVo.STATE_UNAVAILABLE;
                                                                              if(_loc20_ || Boolean(param1))
                                                                              {
                                                                                 §§goto(addr479);
                                                                              }
                                                                           }
                                                                           §§goto(addr668);
                                                                        }
                                                                        addr526:
                                                                        if(§§pop())
                                                                        {
                                                                           if(!(_loc19_ && Boolean(param1)))
                                                                           {
                                                                              §§pop();
                                                                              if(_loc20_ || Boolean(param3))
                                                                              {
                                                                                 §§goto(addr341);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr341);
                                                                     }
                                                                     §§push(§§pop() > §§pop());
                                                                     if(!_loc19_)
                                                                     {
                                                                        §§goto(addr297);
                                                                     }
                                                                     §§goto(addr341);
                                                                  }
                                                                  §§goto(addr338);
                                                                  §§push(0);
                                                               }
                                                               §§goto(addr684);
                                                               §§push(0);
                                                            }
                                                            _loc6_.currentTime = this.timerProxy.currentTimeStamp;
                                                            if(_loc20_ || Boolean(this))
                                                            {
                                                            }
                                                            §§goto(addr501);
                                                         }
                                                         §§push(_loc5_[_loc5_.length - 1].state == ConstructionLayerStepVo.STATE_DONE);
                                                         if(_loc20_)
                                                         {
                                                            §§goto(addr446);
                                                         }
                                                         §§goto(addr341);
                                                      }
                                                      else
                                                      {
                                                         §§push(_loc7_.phaseOrderId);
                                                         if(_loc19_)
                                                         {
                                                         }
                                                      }
                                                      _loc17_ = §§pop();
                                                      if(_loc20_ || Boolean(param2))
                                                      {
                                                         _loc18_ = _loc7_.instantFinshOutput;
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc18_,_loc17_));
                                                            if(_loc20_ || Boolean(param2))
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(_loc20_ || Boolean(param3))
                                                                  {
                                                                     if(!(_loc19_ && Boolean(this)))
                                                                     {
                                                                        if(!(_loc19_ && Boolean(this)))
                                                                        {
                                                                           §§goto(addr646);
                                                                        }
                                                                        §§goto(addr501);
                                                                     }
                                                                  }
                                                                  §§goto(addr684);
                                                               }
                                                               else
                                                               {
                                                                  _loc14_ = §§nextvalue(_loc17_,_loc18_);
                                                                  §§push(_loc14_.resourceConfig);
                                                                  if(_loc20_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!_loc19_)
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc20_ || Boolean(param2))
                                                                           {
                                                                           }
                                                                        }
                                                                        addr602:
                                                                        if(§§pop())
                                                                        {
                                                                           if(!(_loc19_ && Boolean(param1)))
                                                                           {
                                                                              addr610:
                                                                              _loc6_.instantFinishCost = _loc14_.outputAmount;
                                                                           }
                                                                        }
                                                                        continue;
                                                                     }
                                                                     §§pop();
                                                                     if(!_loc19_)
                                                                     {
                                                                        §§push(_loc14_.resourceConfig);
                                                                     }
                                                                     §§goto(addr610);
                                                                  }
                                                                  §§goto(addr602);
                                                                  §§push(§§pop().type == ServerResConst.RESOURCE_REALCURRENCY);
                                                               }
                                                            }
                                                            break;
                                                         }
                                                         §§goto(addr739);
                                                      }
                                                      §§goto(addr685);
                                                   }
                                                   addr411:
                                                   §§push(1);
                                                   if(!_loc19_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(!_loc19_)
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(!_loc19_)
                                                            {
                                                               §§push(_loc5_.length == 0);
                                                               if(!_loc19_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc20_)
                                                                  {
                                                                     §§goto(addr429);
                                                                  }
                                                                  §§goto(addr526);
                                                               }
                                                               §§goto(addr341);
                                                            }
                                                            §§goto(addr646);
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc7_.phaseOrderId);
                                                            if(!_loc19_)
                                                            {
                                                               addr485:
                                                               §§push(param3);
                                                               §§push(1);
                                                            }
                                                         }
                                                         §§goto(addr684);
                                                      }
                                                      addr487:
                                                      if(§§pop() > §§pop())
                                                      {
                                                         if(_loc20_)
                                                         {
                                                            §§goto(addr490);
                                                         }
                                                         §§goto(addr338);
                                                      }
                                                      §§goto(addr501);
                                                   }
                                                   §§goto(addr487);
                                                   §§push(§§pop() + §§pop());
                                                }
                                                §§push(param3);
                                                if(_loc20_)
                                                {
                                                   if(§§pop() < §§pop())
                                                   {
                                                      if(!(_loc19_ && Boolean(param3)))
                                                      {
                                                         §§goto(addr387);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc7_.phaseOrderId);
                                                      if(!(_loc19_ && Boolean(this)))
                                                      {
                                                         §§push(param3);
                                                         if(_loc20_ || Boolean(param3))
                                                         {
                                                         }
                                                         §§goto(addr485);
                                                      }
                                                   }
                                                   §§goto(addr684);
                                                }
                                                §§goto(addr411);
                                             }
                                             _loc6_.phaseID = _loc7_.phaseId;
                                             if(!(_loc19_ && Boolean(param3)))
                                             {
                                                §§goto(addr668);
                                             }
                                             §§goto(addr683);
                                          }
                                          addr206:
                                          §§push(!§§pop());
                                       }
                                    }
                                    §§pop();
                                    if(_loc20_ || Boolean(param2))
                                    {
                                       §§push(_loc7_.phaseType);
                                       if(_loc20_ || Boolean(param3))
                                       {
                                       }
                                       addr201:
                                       §§push(ServerPhaseTypes.INSTANT_CONSTRUCTION);
                                    }
                                    §§goto(addr208);
                                 }
                                 addr199:
                                 §§goto(addr201);
                                 §§push(_loc7_.phaseType);
                              }
                              §§push(!§§pop());
                              if(!_loc19_)
                              {
                                 §§goto(addr182);
                              }
                           }
                        }
                        addr157:
                        if(§§pop())
                        {
                           if(_loc20_ || Boolean(param3))
                           {
                              addr165:
                              §§pop();
                              if(!_loc19_)
                              {
                                 §§push(_loc7_.phaseType);
                                 if(!_loc19_)
                                 {
                                    §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                                    if(_loc20_)
                                    {
                                       addr176:
                                       §§push(§§pop() == §§pop());
                                       if(!_loc19_)
                                       {
                                          §§goto(addr179);
                                       }
                                    }
                                 }
                                 §§goto(addr201);
                              }
                              §§goto(addr199);
                           }
                           §§goto(addr206);
                        }
                        §§goto(addr182);
                     }
                     addr207:
                     if(!§§pop())
                     {
                        continue;
                     }
                     §§goto(addr208);
                  }
                  §§push(§§pop());
                  if(!_loc19_)
                  {
                     if(§§pop())
                     {
                        if(!_loc19_)
                        {
                           §§goto(addr117);
                        }
                        §§goto(addr182);
                     }
                     addr149:
                     §§push(§§pop());
                     if(_loc19_ && Boolean(param2))
                     {
                     }
                     §§goto(addr182);
                  }
                  §§goto(addr157);
               }
               §§push(§§pop() == §§pop());
               if(!_loc19_)
               {
                  §§goto(addr206);
               }
               §§goto(addr207);
            }
            §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
            if(!(_loc19_ && Boolean(param3)))
            {
               §§push(§§pop() == §§pop());
               if(!_loc19_)
               {
                  §§push(!§§pop());
                  if(!_loc19_)
                  {
                     §§goto(addr149);
                  }
                  §§goto(addr206);
               }
               §§goto(addr165);
            }
            §§goto(addr176);
         }
         if(_loc20_)
         {
            §§push(int(_loc5_.length));
            if(!_loc19_)
            {
               _loc8_ = §§pop();
               if(_loc20_ || Boolean(this))
               {
                  §§push(1);
                  if(!(_loc19_ && Boolean(param3)))
                  {
                     _loc9_ = §§pop();
                     if(_loc20_)
                     {
                        §§push(0);
                        if(_loc20_ || Boolean(this))
                        {
                           _loc10_ = §§pop();
                           if(!(_loc19_ && Boolean(param2)))
                           {
                              addr838:
                              §§push(0);
                              if(_loc20_ || Boolean(param1))
                              {
                                 _loc11_ = §§pop();
                                 if(_loc20_)
                                 {
                                    if(param4)
                                    {
                                       if(_loc19_ && Boolean(param3))
                                       {
                                       }
                                    }
                                 }
                                 addr839:
                                 §§push(0);
                              }
                              _loc10_ = §§pop();
                              §§goto(addr839);
                           }
                        }
                     }
                     §§push(0);
                     if(!_loc19_)
                     {
                        _loc9_ = §§pop();
                        if(_loc19_ && Boolean(this))
                        {
                        }
                        §§goto(addr839);
                     }
                  }
               }
            }
            addr840:
            var _loc12_:* = §§pop();
            if(_loc20_ || Boolean(this))
            {
               while(true)
               {
                  if(_loc12_ >= _loc8_)
                  {
                     if(_loc20_)
                     {
                        §§push(param4);
                        if(!_loc19_)
                        {
                           §§push(§§pop());
                           if(_loc20_ || Boolean(param3))
                           {
                              if(§§pop())
                              {
                                 if(_loc20_ || Boolean(this))
                                 {
                                 }
                              }
                              addr943:
                              if(§§pop())
                              {
                                 if(!_loc19_)
                                 {
                                    addr946:
                                    _loc5_[0].instantFinishCost = _loc11_;
                                    if(_loc19_)
                                    {
                                    }
                                 }
                              }
                              break;
                           }
                        }
                        §§pop();
                        if(_loc20_ || Boolean(param1))
                        {
                        }
                        break;
                     }
                     addr953:
                     _loc5_[0].displayInstantButton = false;
                     break;
                  }
                  _loc5_[_loc12_].stepIndex = _loc9_;
                  if(!(_loc19_ && Boolean(param3)))
                  {
                     _loc5_[_loc12_].numIndices = _loc8_ - _loc10_;
                     if(!_loc19_)
                     {
                        _loc9_++;
                        if(_loc19_)
                        {
                        }
                        §§goto(addr946);
                     }
                     break;
                  }
                  continue;
                  §§goto(addr943);
               }
               return _loc5_;
               addr899:
            }
            while(true)
            {
               §§push(_loc11_);
               if(!_loc19_)
               {
                  §§push(§§pop() + _loc5_[_loc12_].instantFinishCost);
               }
               _loc11_ = §§pop();
               if(_loc20_ || Boolean(param3))
               {
                  _loc12_++;
                  if(!(_loc19_ && Boolean(this)))
                  {
                     §§goto(addr899);
                  }
                  §§goto(addr953);
               }
               break;
            }
            §§goto(addr946);
         }
         §§push(1);
         if(_loc20_ || Boolean(param1))
         {
            §§goto(addr838);
         }
         §§goto(addr840);
      }
      
      public function UpdateConstructionLayerVoResources(param1:ConstructionLayerVo) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConstructionLayerStepVo = null;
         §§push(this.resourcesProxy.realCurrency);
         if(_loc8_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         §§push(this.timerProxy.currentTimeStamp);
         if(_loc8_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!(_loc7_ && Boolean(this)))
         {
            param1.rcStock = _loc2_;
         }
         for each(_loc4_ in param1.constructionSteps)
         {
            §§push(_loc4_.configOutput);
            if(!_loc7_)
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!_loc7_)
               {
                  §§push(_loc4_.configOutput);
                  if(_loc8_ || _loc3_)
                  {
                  }
                  addr105:
                  if(§§pop().goodConfig)
                  {
                     if(_loc8_ || Boolean(this))
                     {
                        _loc4_.currentStock = this.goodsProxy.getCurrentStockOfGood(_loc4_.configOutput.goodConfig.id);
                        if(_loc8_)
                        {
                        }
                     }
                     addr137:
                     _loc4_.currentTime = _loc3_;
                     continue;
                  }
               }
               addr132:
               _loc4_.rcStock = _loc2_;
               if(_loc7_)
               {
                  continue;
               }
               §§goto(addr137);
            }
            if(§§pop().resourceConfig)
            {
               if(_loc7_ && _loc3_)
               {
                  continue;
               }
               _loc4_.currentStock = this.resourcesProxy.getResourceAmountByConstant(_loc4_.configOutput.resourceConfig.type);
               if(_loc8_)
               {
               }
            }
            else
            {
               §§goto(addr105);
               §§push(_loc4_.configOutput);
            }
            §§goto(addr132);
         }
      }
      
      private function get goodsProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._goodsProxy);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._goodsProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            §§goto(addr41);
         }
         addr41:
         this._goodsProxy;
         return §§pop();
      }
      
      private function get resourcesProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._resourcesProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               addr44:
               §§push(this._resourcesProxy);
            }
            return §§pop();
         }
         this._resourcesProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr44);
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._timerProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  }
               }
            }
            §§goto(addr41);
         }
         addr41:
         this._timerProxy;
         return §§pop();
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._configProxy);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr61:
               §§push(this._configProxy);
            }
            return §§pop();
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr61);
      }
   }
}

