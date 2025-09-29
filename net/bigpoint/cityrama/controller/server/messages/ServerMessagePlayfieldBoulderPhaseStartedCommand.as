package net.bigpoint.cityrama.controller.server.messages
{
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayfieldBoulderPhaseStartedCommand extends SimpleCommand implements ICommand
   {
      public function ServerMessagePlayfieldBoulderPhaseStartedCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      private static function checkSameOutputAndAdd(param1:Vector.<ConfigOutputDTO>) : Vector.<ConfigOutputDTO>
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc2_:Vector.<ConfigOutputDTO> = null;
         var _loc5_:Boolean = false;
         var _loc6_:ConfigOutputDTO = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc8_:ConfigOutputDTO = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc3_:Vector.<ConfigOutputDTO> = new Vector.<ConfigOutputDTO>();
         var _loc4_:Vector.<ConfigOutputDTO> = new Vector.<ConfigOutputDTO>();
         for each(_loc6_ in param1)
         {
            if(!(_loc14_ && Boolean(_loc3_)))
            {
               _loc5_ = false;
               if(_loc15_)
               {
               }
               addr181:
               var _loc12_:* = 0;
               addr182:
               var _loc13_:* = _loc4_;
               loop1:
               while(true)
               {
                  §§push(§§hasnext(_loc13_,_loc12_));
                  addr231:
                  for(; §§pop(); continue loop1)
                  {
                     _loc9_ = §§nextvalue(_loc12_,_loc13_);
                     if(!(_loc14_ && Boolean(param1)))
                     {
                        if(_loc6_.configId == _loc9_.configId)
                        {
                           if(!(_loc14_ && ServerMessagePlayfieldBoulderPhaseStartedCommand))
                           {
                              §§push(_loc9_);
                              §§push(_loc9_.outputAmount);
                              if(_loc15_)
                              {
                                 §§push(§§pop() + _loc6_.outputAmount);
                              }
                              §§pop().outputAmount = §§pop();
                              if(_loc15_ || Boolean(param1))
                              {
                              }
                           }
                           addr229:
                           break loop1;
                        }
                        continue;
                     }
                     _loc5_ = true;
                     §§goto(addr229);
                  }
                  break;
               }
               addr232:
               if(!(_loc14_ && Boolean(param1)))
               {
                  if(!_loc5_)
                  {
                     if(!(_loc14_ && Boolean(param1)))
                     {
                        _loc4_.push(_loc6_);
                     }
                  }
               }
               continue;
               addr230:
               addr180:
            }
            if(_loc6_.goodConfig != null)
            {
               if(_loc15_ || Boolean(param1))
               {
                  §§push(0);
                  if(_loc15_ || Boolean(param1))
                  {
                     _loc12_ = §§pop();
                     if(!(_loc14_ && Boolean(_loc2_)))
                     {
                        _loc13_ = _loc3_;
                        while(true)
                        {
                           §§push(§§hasnext(_loc13_,_loc12_));
                           if(_loc15_)
                           {
                              if(!§§pop())
                              {
                                 if(!(_loc14_ && Boolean(_loc3_)))
                                 {
                                    break;
                                 }
                              }
                              else
                              {
                                 _loc8_ = §§nextvalue(_loc12_,_loc13_);
                                 if(_loc15_ || Boolean(param1))
                                 {
                                    if(_loc6_.configId == _loc8_.configId)
                                    {
                                       if(_loc14_ && Boolean(param1))
                                       {
                                       }
                                       addr140:
                                       break;
                                    }
                                    continue;
                                 }
                                 §§push(_loc8_);
                                 §§push(_loc8_.outputAmount);
                                 if(!(_loc14_ && ServerMessagePlayfieldBoulderPhaseStartedCommand))
                                 {
                                    §§push(§§pop() + _loc6_.outputAmount);
                                 }
                                 §§pop().outputAmount = §§pop();
                                 if(!_loc14_)
                                 {
                                    _loc5_ = true;
                                 }
                                 §§goto(addr140);
                              }
                           }
                           else
                           {
                              §§goto(addr231);
                           }
                           §§goto(addr232);
                        }
                        if(!_loc14_)
                        {
                           if(!_loc5_)
                           {
                              if(!(_loc14_ && ServerMessagePlayfieldBoulderPhaseStartedCommand))
                              {
                                 _loc3_.push(_loc6_);
                              }
                           }
                        }
                        continue;
                     }
                     §§goto(addr230);
                  }
                  §§goto(addr182);
               }
               §§goto(addr181);
            }
            else if(_loc6_.resourceConfig == null)
            {
               continue;
            }
            §§goto(addr180);
         }
         _loc2_ = _loc3_;
         if(_loc15_ || Boolean(_loc2_))
         {
            var _loc10_:int = 0;
            if(_loc15_ || Boolean(_loc2_))
            {
               for each(_loc7_ in _loc4_)
               {
                  if(!_loc14_)
                  {
                     _loc2_.push(_loc7_);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc6_:Vector.<PhaseDTO> = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:ConfigPhaseDTO = null;
         var _loc10_:Vector.<ConfigOutputDTO> = null;
         var _loc11_:ConfigOutputDTO = null;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc4_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc5_:BoulderFieldObject = _loc3_.getBillboardById(_loc2_.json.bid) as BoulderFieldObject;
         if(_loc5_ != null)
         {
            _loc6_ = new Vector.<PhaseDTO>();
            for each(_loc7_ in _loc2_.json.ph)
            {
               if(_loc14_ || Boolean(param1))
               {
                  _loc6_.push(ConfigFactory.buildPhaseDTOForConfigPlayfieldItem(_loc7_,_loc5_.boulderObjectVo.configPlayfieldItemVo));
               }
            }
            if(!_loc15_)
            {
               _loc5_.boulderObjectVo.activePhases = _loc6_;
            }
            _loc8_ = {};
            _loc8_.eo = _loc2_.json.out;
            if(_loc14_ || Boolean(_loc2_))
            {
               if(_loc8_.eo.length > 0)
               {
                  if(!_loc15_)
                  {
                     _loc9_ = new ConfigPhaseDTO(_loc8_);
                     _loc10_ = new Vector.<ConfigOutputDTO>();
                     if(_loc14_)
                     {
                        var _loc12_:int = 0;
                        if(_loc14_)
                        {
                           for each(_loc11_ in _loc9_.listEntryOutputs)
                           {
                              §§push(_loc11_.type);
                              if(_loc14_)
                              {
                                 §§push(ServerOutputConstants.GOOD);
                                 if(_loc14_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc14_ || Boolean(_loc2_)))
                                       {
                                          continue;
                                       }
                                       _loc11_.goodConfig = _loc4_.config.goods[_loc11_.configId];
                                       if(!(_loc14_ || Boolean(_loc3_)))
                                       {
                                          continue;
                                       }
                                    }
                                    else
                                    {
                                       §§push(_loc11_.type);
                                    }
                                    addr221:
                                    _loc10_.push(_loc11_);
                                    continue;
                                 }
                                 addr203:
                                 if(§§pop() == §§pop())
                                 {
                                    if(!(_loc14_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                    _loc11_.resourceConfig = _loc4_.config.resources[_loc11_.configId];
                                    if(_loc15_)
                                    {
                                       continue;
                                    }
                                 }
                                 §§goto(addr221);
                              }
                              §§goto(addr203);
                              §§push(ServerOutputConstants.RESOURCE);
                           }
                        }
                     }
                     _loc10_ = checkSameOutputAndAdd(_loc10_);
                     if(!_loc15_)
                     {
                        _loc9_.listEntryOutputs = _loc10_;
                        if(!_loc15_)
                        {
                           §§push(_loc5_.boulderObjectVo);
                           if(_loc14_)
                           {
                              §§pop().boulderVo.currentOutput = _loc10_;
                              if(_loc14_ || Boolean(param1))
                              {
                                 §§push(_loc5_.boulderObjectVo);
                              }
                           }
                           §§pop().informationFloaterPhase = _loc9_;
                           if(_loc15_)
                           {
                           }
                        }
                     }
                  }
               }
               else
               {
                  _loc5_.boulderObjectVo.informationFloaterPhase = new ConfigPhaseDTO(null);
               }
            }
            _loc5_.billboardObjectVo.userInteractionLocked = true;
            if(_loc14_)
            {
               _loc5_.invalidateBoulderDemolitionAssetManager();
            }
         }
         _loc5_.billboardObjectVo.invalidate();
      }
   }
}

