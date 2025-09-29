package net.bigpoint.cityrama.controller.server.messages
{
   import flash.net.SharedObject;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ScheduledDropFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.RandomHarvestPhaseDTO;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.InformationFloaterManager;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessageBuildingProcessHarvestPhaseCommand extends SimpleCommand implements ICommand
   {
      public function ClientMessageBuildingProcessHarvestPhaseCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc38_:Boolean = false;
         var _loc39_:Boolean = true;
         var _loc4_:* = false;
         var _loc5_:ServerCommunicationProxy = null;
         var _loc6_:Object = null;
         var _loc7_:PlayfieldObjectsProxy = null;
         var _loc8_:BillboardObject = null;
         var _loc9_:ConfigPhaseDTO = null;
         var _loc10_:* = null;
         var _loc11_:PhaseDTO = null;
         var _loc12_:MessageVo = null;
         var _loc13_:ProductionFieldObjectVo = null;
         var _loc14_:SharedObject = null;
         var _loc15_:Vector.<ProductionGoodObjectVo> = null;
         var _loc16_:ProductionGoodObjectVo = null;
         var _loc17_:ProductionGoodObjectVo = null;
         var _loc18_:* = null;
         var _loc19_:* = null;
         var _loc20_:* = false;
         var _loc21_:* = null;
         var _loc22_:ConfigOutputDTO = null;
         var _loc23_:* = false;
         var _loc24_:NeedVo = null;
         var _loc25_:ConfigPhaseDTO = null;
         var _loc26_:ConfigResourceDTO = null;
         var _loc27_:Object = null;
         var _loc28_:ConfigOutputDTO = null;
         var _loc29_:RandomHarvestPhaseDTO = null;
         var _loc30_:ConfigOutputDTO = null;
         var _loc31_:ConfigOutputDTO = null;
         var _loc32_:Object = null;
         var _loc33_:ConfigOutputDTO = null;
         var _loc2_:Object = param1.getBody();
         var _loc3_:BillboardObjectVo = _loc2_.vo;
         if(!(_loc38_ && Boolean(_loc2_)))
         {
            if(_loc3_)
            {
               if(_loc39_ || Boolean(this))
               {
               }
               addr131:
               if(_loc2_.silent)
               {
                  if(_loc39_)
                  {
                     addr139:
                     _loc4_ = Boolean(_loc2_.silent);
                     addr136:
                  }
               }
               _loc5_ = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
               _loc6_ = new Object();
               _loc6_.bid = _loc3_.buildingDTO.id;
               _loc7_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
               _loc8_ = _loc7_.getBillboardById(_loc6_.bid);
               if(_loc39_ || Boolean(param1))
               {
                  §§push(_loc3_ is ResidentialFieldObjectVo);
                  if(_loc39_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc39_)
                        {
                           §§push(ServerPhaseTypes.RESIDENTIAL);
                           if(_loc39_)
                           {
                              §§push(§§pop());
                              if(!(_loc38_ && Boolean(this)))
                              {
                                 _loc10_ = §§pop();
                                 if(!(_loc39_ || Boolean(_loc3_)))
                                 {
                                    addr239:
                                    §§push(_loc3_ is ScheduledDropFieldObjectVo);
                                    if(_loc38_ && Boolean(_loc2_))
                                    {
                                    }
                                    if(!§§pop())
                                    {
                                    }
                                 }
                                 addr353:
                                 var _loc34_:int = 0;
                                 if(_loc39_)
                                 {
                                    loop1:
                                    for each(_loc11_ in _loc3_.buildingDTO.activePhases)
                                    {
                                       §§push(_loc11_.config);
                                       if(_loc39_ || Boolean(_loc3_))
                                       {
                                          if(§§pop().phaseType != _loc10_)
                                          {
                                             continue;
                                          }
                                          if(!_loc38_)
                                          {
                                             _loc6_.pid = _loc11_.phaseId;
                                          }
                                          §§push(_loc11_.config);
                                       }
                                       _loc9_ = §§pop();
                                       if(!(_loc38_ && Boolean(_loc3_)))
                                       {
                                          §§push(_loc10_);
                                          if(_loc39_ || Boolean(_loc2_))
                                          {
                                             §§push(ServerPhaseTypes.RESIDENTIAL);
                                             if(!_loc38_)
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   addr934:
                                                   if(_loc39_ || Boolean(param1))
                                                   {
                                                      §§push((_loc8_ as ResidentialFieldObject).residentialFieldObjectVo.currentResidentType);
                                                      if(_loc38_ && Boolean(_loc3_))
                                                      {
                                                      }
                                                      addr433:
                                                      _loc18_ = §§pop();
                                                      if(!_loc38_)
                                                      {
                                                         _loc21_ = "";
                                                         if(_loc38_)
                                                         {
                                                         }
                                                         addr1089:
                                                         §§push(_loc4_);
                                                         if(_loc39_)
                                                         {
                                                            addr1092:
                                                            if(!§§pop())
                                                            {
                                                               if(_loc39_ || Boolean(_loc2_))
                                                               {
                                                                  addr1100:
                                                                  _loc3_.informationFloaterPhase = _loc9_;
                                                                  addr1111:
                                                                  if(_loc39_)
                                                                  {
                                                                     addr1105:
                                                                     §§push(OptionsGlobalVariables.getInstance().showDropIcons);
                                                                  }
                                                                  facade.sendNotification(ApplicationNotificationConstants.EVALUATE_DROPS,{
                                                                     "tO":_loc8_,
                                                                     "cP":_loc9_
                                                                  });
                                                               }
                                                            }
                                                            continue;
                                                         }
                                                         if(!§§pop())
                                                         {
                                                            continue;
                                                         }
                                                         if(_loc38_)
                                                         {
                                                            continue;
                                                         }
                                                         §§goto(addr1111);
                                                      }
                                                      addr910:
                                                      §§push(_loc11_.config.phaseType);
                                                   }
                                                   _loc29_ = _loc11_ as RandomHarvestPhaseDTO;
                                                   if(!(_loc38_ && Boolean(_loc2_)))
                                                   {
                                                      ConfigFactory.buildRandomHarvestPhaseDTO(_loc29_);
                                                   }
                                                   _loc9_ = new ConfigPhaseDTO(new Object());
                                                   if(_loc39_)
                                                   {
                                                      §§push(0);
                                                      if(!_loc38_)
                                                      {
                                                         var _loc36_:* = §§pop();
                                                         if(!_loc38_)
                                                         {
                                                            var _loc37_:* = _loc29_.rewards;
                                                            loop2:
                                                            while(true)
                                                            {
                                                               §§push(§§hasnext(_loc37_,_loc36_));
                                                               if(!_loc38_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     _loc30_ = §§nextvalue(_loc36_,_loc37_);
                                                                     if(!_loc38_)
                                                                     {
                                                                        _loc9_.listEntryOutputs.push(_loc30_);
                                                                     }
                                                                     continue;
                                                                  }
                                                                  if(_loc39_)
                                                                  {
                                                                     if(_loc38_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                     addr1001:
                                                                     _loc37_ = _loc11_.config.listEntryOutputs;
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc37_,_loc36_));
                                                                        break loop2;
                                                                     }
                                                                  }
                                                               }
                                                               break;
                                                            }
                                                            while(true)
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  §§goto(addr1087);
                                                               }
                                                               else
                                                               {
                                                                  _loc33_ = §§nextvalue(_loc36_,_loc37_);
                                                                  §§push(_loc33_.resourceConfig);
                                                                  if(!(_loc38_ && Boolean(this)))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!(_loc38_ && Boolean(this)))
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc39_)
                                                                           {
                                                                              §§pop();
                                                                              addr1044:
                                                                              if(!_loc38_)
                                                                              {
                                                                                 §§push(_loc33_.resourceConfig);
                                                                              }
                                                                              (_loc32_ = new Object()).t = _loc33_.type;
                                                                              if(!_loc38_)
                                                                              {
                                                                                 _loc32_.cid = _loc33_.configId;
                                                                                 if(_loc39_ || Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                                 addr1070:
                                                                                 _loc31_ = new ConfigOutputDTO(_loc32_);
                                                                                 _loc31_.resourceConfig = _loc33_.resourceConfig;
                                                                                 if(!_loc38_)
                                                                                 {
                                                                                    _loc9_.listEntryOutputs.push(_loc31_);
                                                                                 }
                                                                                 continue;
                                                                              }
                                                                              _loc32_.o = this.calculatedOutputAmount(_loc33_);
                                                                              §§goto(addr1070);
                                                                           }
                                                                        }
                                                                     }
                                                                     addr1043:
                                                                     if(!§§pop())
                                                                     {
                                                                        continue;
                                                                     }
                                                                     §§goto(addr1044);
                                                                  }
                                                                  §§goto(addr1043);
                                                                  §§push(§§pop().type == ServerResConst.RESOURCE_EXPERIENCE);
                                                               }
                                                            }
                                                         }
                                                         if(!_loc38_)
                                                         {
                                                            §§push(0);
                                                         }
                                                      }
                                                      _loc36_ = §§pop();
                                                      if(_loc39_)
                                                      {
                                                         §§goto(addr1001);
                                                      }
                                                      §§goto(addr1087);
                                                   }
                                                   §§goto(addr1089);
                                                }
                                                else
                                                {
                                                   §§push(_loc10_);
                                                   if(!(_loc38_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(ServerPhaseTypes.RANDOM_REWARD_HARVEST);
                                                      if(_loc39_)
                                                      {
                                                      }
                                                      addr915:
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc39_ || Boolean(param1))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc39_)
                                                            {
                                                            }
                                                         }
                                                         addr933:
                                                         if(§§pop())
                                                         {
                                                            §§goto(addr934);
                                                         }
                                                         §§goto(addr1089);
                                                      }
                                                      §§pop();
                                                      if(!_loc38_)
                                                      {
                                                         addr930:
                                                         §§goto(addr933);
                                                         §§push(_loc11_ is RandomHarvestPhaseDTO);
                                                      }
                                                      §§goto(addr934);
                                                   }
                                                }
                                                addr913:
                                                §§goto(addr915);
                                                §§push(ServerPhaseTypes.RANDOM_REWARD_HARVEST);
                                             }
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc39_)
                                                {
                                                   §§goto(addr910);
                                                }
                                                §§goto(addr930);
                                             }
                                             §§goto(addr1089);
                                          }
                                          §§push(§§pop());
                                          if(!_loc38_)
                                          {
                                             §§goto(addr433);
                                          }
                                          §§goto(addr913);
                                       }
                                       _loc36_ = 0;
                                       for each(_loc22_ in _loc11_.config.listEntryOutputs)
                                       {
                                          §§push(_loc22_.resourceConfig);
                                          if(_loc39_ || Boolean(param1))
                                          {
                                             if(§§pop() == null)
                                             {
                                                continue;
                                             }
                                             if(_loc39_)
                                             {
                                                §§push(_loc22_.resourceConfig);
                                                if(_loc39_ || Boolean(param1))
                                                {
                                                }
                                                addr491:
                                                §§push(§§pop().type);
                                                if(_loc39_)
                                                {
                                                   addr494:
                                                   §§push(§§pop());
                                                }
                                                _loc19_ = §§pop();
                                                break;
                                             }
                                             addr489:
                                             §§goto(addr491);
                                             §§push(_loc22_.resourceConfig);
                                          }
                                          §§push(§§pop().type);
                                          if(!_loc38_)
                                          {
                                             if(§§pop() == ServerResConst.RESOURCE_EXPERIENCE)
                                             {
                                                continue;
                                             }
                                             if(_loc39_ || Boolean(this))
                                             {
                                                §§goto(addr489);
                                             }
                                             §§goto(addr491);
                                          }
                                          §§goto(addr494);
                                       }
                                       if(!_loc38_)
                                       {
                                          if(_loc39_ || Boolean(param1))
                                          {
                                             §§push(_loc18_);
                                             if(_loc39_ || Boolean(_loc2_))
                                             {
                                                loop6:
                                                while(true)
                                                {
                                                   _loc36_ = §§pop();
                                                   if(!(_loc38_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(ServerResConst.RESOURCE_RICHMEN);
                                                      if(!_loc38_)
                                                      {
                                                         §§push(_loc36_);
                                                         if(_loc39_ || Boolean(_loc2_))
                                                         {
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!_loc39_)
                                                               {
                                                                  addr722:
                                                                  §§push(1);
                                                                  if(_loc38_)
                                                                  {
                                                                  }
                                                               }
                                                               addr733:
                                                            }
                                                            else
                                                            {
                                                               §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                               if(_loc39_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(_loc36_);
                                                                  if(_loc38_)
                                                                  {
                                                                  }
                                                                  addr729:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     addr730:
                                                                     §§push(2);
                                                                     if(_loc39_)
                                                                     {
                                                                        §§goto(addr733);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(3);
                                                                  }
                                                               }
                                                            }
                                                            addr738:
                                                            if(_loc39_ || Boolean(param1))
                                                            {
                                                               switch(§§pop())
                                                               {
                                                                  case 0:
                                                                     §§push(_loc19_);
                                                                     if(_loc39_)
                                                                     {
                                                                        §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                                        if(!_loc38_)
                                                                        {
                                                                           if(§§pop() != §§pop())
                                                                           {
                                                                              if(_loc39_)
                                                                              {
                                                                                 §§push(true);
                                                                                 if(_loc39_)
                                                                                 {
                                                                                    _loc20_ = §§pop();
                                                                                    addr633:
                                                                                    if(!(_loc38_ && Boolean(this)))
                                                                                    {
                                                                                       §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                                                       if(_loc38_ && Boolean(param1))
                                                                                       {
                                                                                       }
                                                                                       addr623:
                                                                                       §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                                                    }
                                                                                    §§push(true);
                                                                                    if(_loc38_ && Boolean(_loc2_))
                                                                                    {
                                                                                    }
                                                                                    addr760:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(!(_loc38_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          addr769:
                                                                                          §§pop();
                                                                                          if(_loc38_ && Boolean(_loc3_))
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr1105);
                                                                                       }
                                                                                       §§goto(addr1092);
                                                                                    }
                                                                                    addr790:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc39_)
                                                                                       {
                                                                                          addr793:
                                                                                          break loop6;
                                                                                       }
                                                                                       §§goto(addr1105);
                                                                                    }
                                                                                    §§goto(addr1089);
                                                                                 }
                                                                                 _loc20_ = §§pop();
                                                                                 if(_loc39_)
                                                                                 {
                                                                                    addr644:
                                                                                    §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                                                    if(_loc38_ && Boolean(param1))
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    §§push(§§pop());
                                                                                    if(_loc38_)
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    addr656:
                                                                                    _loc21_ = §§pop();
                                                                                    if(_loc39_ || Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr1100);
                                                                                 }
                                                                                 addr664:
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr618:
                                                                              }
                                                                              addr749:
                                                                              §§push(_loc20_);
                                                                              if(_loc39_ || Boolean(param1))
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc39_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr769);
                                                                              }
                                                                              §§goto(addr760);
                                                                           }
                                                                           addr553:
                                                                           §§goto(addr749);
                                                                        }
                                                                        addr625:
                                                                        if(§§pop() != §§pop())
                                                                        {
                                                                           if(_loc39_ || Boolean(this))
                                                                           {
                                                                              §§goto(addr633);
                                                                           }
                                                                           §§goto(addr644);
                                                                        }
                                                                        §§goto(addr664);
                                                                     }
                                                                     §§push(§§pop());
                                                                     if(!_loc38_)
                                                                     {
                                                                        _loc21_ = §§pop();
                                                                        if(_loc39_ || Boolean(_loc3_))
                                                                        {
                                                                           §§goto(addr553);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr644);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr623);
                                                                     }
                                                                     §§goto(addr664);
                                                                  case 1:
                                                                     §§push(_loc19_);
                                                                     if(_loc39_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                                        if(_loc39_ || Boolean(param1))
                                                                        {
                                                                           if(§§pop() != §§pop())
                                                                           {
                                                                              if(_loc38_)
                                                                              {
                                                                                 continue loop1;
                                                                              }
                                                                              §§push(true);
                                                                              if(!(_loc38_ && Boolean(_loc2_)))
                                                                              {
                                                                                 _loc20_ = §§pop();
                                                                                 if(_loc39_ || Boolean(this))
                                                                                 {
                                                                                    §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                                                    if(!(_loc38_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       §§push(§§pop());
                                                                                       if(_loc39_ || Boolean(this))
                                                                                       {
                                                                                          _loc21_ = §§pop();
                                                                                          if(_loc38_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr793);
                                                                                       }
                                                                                       §§goto(addr749);
                                                                                    }
                                                                                    §§goto(addr656);
                                                                                 }
                                                                                 break;
                                                                              }
                                                                              §§goto(addr1089);
                                                                           }
                                                                           §§goto(addr618);
                                                                        }
                                                                        §§goto(addr625);
                                                                     }
                                                                     §§goto(addr623);
                                                                  case 2:
                                                                     §§push(_loc19_);
                                                                     if(!_loc38_)
                                                                     {
                                                                        §§goto(addr623);
                                                                     }
                                                                     break;
                                                                  default:
                                                                     §§goto(addr749);
                                                               }
                                                               §§goto(addr1100);
                                                            }
                                                            break;
                                                         }
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!(_loc38_ && Boolean(_loc2_)))
                                                            {
                                                               §§goto(addr722);
                                                            }
                                                            §§goto(addr738);
                                                         }
                                                         else
                                                         {
                                                            §§push(ServerResConst.RESOURCE_WORKERS);
                                                         }
                                                         §§goto(addr730);
                                                      }
                                                      §§goto(addr729);
                                                      §§push(_loc36_);
                                                   }
                                                   §§push(0);
                                                   if(_loc38_)
                                                   {
                                                      §§goto(addr733);
                                                   }
                                                   §§goto(addr738);
                                                }
                                                _loc36_ = §§pop();
                                             }
                                             addr778:
                                             §§push(§§pop() == "");
                                             if(!(_loc38_ && Boolean(this)))
                                             {
                                                §§push(!§§pop());
                                                if(!_loc38_)
                                                {
                                                   §§goto(addr790);
                                                }
                                             }
                                             §§goto(addr1089);
                                          }
                                          §§goto(addr778);
                                          §§push(_loc21_);
                                       }
                                       for each(_loc24_ in (_loc8_ as ResidentialFieldObject).residentialFieldObjectVo.residentialNeeds)
                                       {
                                          §§push(_loc24_.isSatisfied);
                                          if(_loc39_ || Boolean(_loc2_))
                                          {
                                             if(§§pop())
                                             {
                                                addr828:
                                                if(!(_loc38_ && Boolean(this)))
                                                {
                                                   §§push(true);
                                                }
                                                break;
                                             }
                                             continue;
                                          }
                                          _loc23_ = §§pop();
                                          §§goto(addr828);
                                       }
                                       if(!(_loc38_ && Boolean(_loc2_)))
                                       {
                                          if(_loc23_)
                                          {
                                          }
                                          §§goto(addr633);
                                       }
                                       _loc25_ = _loc11_.config.clone();
                                       _loc26_ = this.getConfigResourceDTO(_loc21_);
                                       _loc27_ = new Object();
                                       _loc27_.t = ServerOutputConstants.RESOURCE;
                                       if(_loc39_)
                                       {
                                          _loc27_.o = InformationFloaterManager.EMPTY_RESOURCE_AMOUNT;
                                          if(_loc39_)
                                          {
                                          }
                                          addr872:
                                          _loc28_ = new ConfigOutputDTO(_loc27_);
                                          _loc28_.resourceConfig = _loc26_;
                                          if(_loc39_ || Boolean(_loc2_))
                                          {
                                             _loc25_.listEntryOutputs.push(_loc28_);
                                          }
                                          _loc9_ = _loc25_;
                                          §§goto(addr633);
                                       }
                                       _loc27_.cid = _loc26_.id;
                                       §§goto(addr872);
                                    }
                                 }
                                 _loc12_ = _loc5_.createMessage(_loc6_,ServerMessageConstants.PLAYFIELD_BUILDING_PROCESSPHASE);
                                 if(!(_loc38_ && Boolean(_loc3_)))
                                 {
                                    _loc5_.sendMessage(_loc12_);
                                 }
                              }
                           }
                           addr267:
                           _loc10_ = §§pop();
                           addr266:
                           if(!_loc38_)
                           {
                              addr270:
                           }
                           §§goto(addr353);
                        }
                        addr275:
                        _loc13_ = _loc3_ as ProductionFieldObjectVo;
                        if(!_loc38_)
                        {
                           §§push(ServerPhaseTypes.PRODUCTION);
                           if(_loc39_)
                           {
                              §§push(§§pop());
                           }
                           _loc10_ = §§pop();
                        }
                        _loc14_ = SharedObject.getLocal(OptionsMenuProxy.NAME);
                        if(_loc14_)
                        {
                           _loc15_ = MainLayerProxy(facade.retrieveProxy(MainLayerProxy.NAME)).getProductionOptions(_loc13_);
                           for each(_loc17_ in _loc15_)
                           {
                              if(_loc17_.config.id == _loc13_.currentGoodInProduction.id)
                              {
                                 _loc16_ = _loc17_;
                                 break;
                              }
                           }
                           if(_loc39_ || Boolean(param1))
                           {
                              if(_loc16_)
                              {
                                 if(_loc38_)
                                 {
                                 }
                              }
                           }
                           _loc14_.data[_loc13_.buildingDTO.id] = _loc15_.indexOf(_loc16_);
                        }
                        §§goto(addr353);
                     }
                     else
                     {
                        §§push(_loc3_ is TownHallFieldObjectVo);
                        if(!(_loc38_ && Boolean(_loc3_)))
                        {
                           if(!§§pop())
                           {
                              if(!(_loc38_ && Boolean(param1)))
                              {
                                 §§pop();
                                 if(!(_loc38_ && Boolean(this)))
                                 {
                                    §§goto(addr239);
                                 }
                                 §§goto(addr275);
                              }
                              §§goto(addr239);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc38_ && Boolean(this)))
                     {
                        §§push(ServerPhaseTypes.RANDOM_REWARD_HARVEST);
                        if(!(_loc38_ && Boolean(_loc2_)))
                        {
                           §§goto(addr266);
                        }
                        §§goto(addr267);
                     }
                     §§goto(addr270);
                  }
                  else
                  {
                     §§goto(addr239);
                     §§push(_loc3_ is ProductionFieldObjectVo);
                  }
               }
               §§goto(addr353);
            }
            return;
         }
         §§push(false);
         if(_loc39_)
         {
            _loc4_ = §§pop();
            if(!_loc38_)
            {
               §§goto(addr131);
            }
            §§goto(addr136);
         }
         §§goto(addr139);
      }
      
      private function calculatedOutputAmount(param1:ConfigOutputDTO) : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§push(param1.outputAmount);
         if(_loc4_ || Boolean(param1))
         {
            §§push(§§pop() * Math.pow(_loc2_.userLevel,param1.multiplier));
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(§§pop());
            }
         }
         var _loc3_:* = §§pop();
         if(_loc4_)
         {
            §§push(_loc3_);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(100);
               if(!_loc5_)
               {
                  if(§§pop() >= §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(RandomUtilities.getSignificantDigits(_loc3_,2));
                        if(!_loc5_)
                        {
                           §§push(§§pop());
                           if(_loc4_ || Boolean(this))
                           {
                              _loc3_ = §§pop();
                              if(_loc5_ && _loc3_)
                              {
                              }
                              addr114:
                              §§push(_loc3_);
                              if(_loc5_)
                              {
                              }
                           }
                        }
                     }
                     addr127:
                     return _loc3_;
                     addr126:
                  }
                  else
                  {
                     §§push(Math.round(_loc3_ * 0.2) * 5);
                     if(_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           _loc3_ = §§pop();
                           if(!_loc5_)
                           {
                              §§goto(addr114);
                           }
                           §§goto(addr126);
                        }
                     }
                  }
                  addr125:
                  _loc3_ = §§pop();
                  §§goto(addr126);
               }
               addr118:
               if(§§pop() < §§pop())
               {
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr126);
            }
            §§goto(addr118);
            §§push(1);
         }
         §§push(1);
         if(_loc4_)
         {
            §§goto(addr125);
         }
         §§goto(addr127);
      }
      
      private function getConfigResourceDTO(param1:String) : ConfigResourceDTO
      {
         var _loc2_:GameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         var _loc3_:Number = Number(_loc2_.resourcesIds[param1]);
         return _loc2_.resources[_loc3_];
      }
   }
}

