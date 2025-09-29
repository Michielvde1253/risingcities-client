package net.bigpoint.cityrama.controller.urbies.walker
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.utils.setTimeout;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.SimpleWalker;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.urbies.CitizenConstants;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import net.bigpoint.cityrama.model.urbies.vo.AnimationConditionsVo;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.UrbieObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WalkerPathCompleteCommand extends SimpleCommand
   {
      public function WalkerPathCompleteCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc7_:AnimationConditionsVo = null;
         var _loc8_:SoundProxy = null;
         var _loc2_:IWalker = param1.getBody() as IWalker;
         var _loc3_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc4_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         var _loc5_:UrbieLifeVo = _loc3_.dictionary[_loc2_.id];
         var _loc6_:UrbieObject = _loc3_.urbieObjectDictionary[_loc2_.id];
         if(_loc6_)
         {
            _loc7_ = null;
            for each(_loc7_ in _loc6_.animationStartConditions)
            {
               if(_loc7_.startCondition == param1.getName())
               {
                  break;
               }
            }
            if(!(_loc11_ && Boolean(_loc2_)))
            {
               if(_loc7_)
               {
                  addr177:
                  if(!_loc11_)
                  {
                     §§push(_loc7_.framesetName);
                     if(_loc12_)
                     {
                        §§push("_movein");
                        if(_loc12_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 _loc2_.pausePath();
                                 if(_loc11_ && Boolean(param1))
                                 {
                                 }
                                 addr213:
                                 _loc8_ = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                                 _loc8_.stopEmergencyCitizenSoundByCitizenID(_loc6_.urbieLifeVo.config.citizenID);
                                 if(_loc12_)
                                 {
                                    setTimeout(this.animationComplete,_loc7_.duration * 1000,_loc6_,_loc2_);
                                 }
                              }
                           }
                           else
                           {
                              §§push(_loc7_.framesetName);
                           }
                           addr263:
                        }
                        addr169:
                        if(§§pop() == §§pop())
                        {
                           if(_loc12_ || Boolean(_loc2_))
                           {
                           }
                           addr193:
                           §§push(_loc6_.framesetStrategy);
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              addr204:
                              addr202:
                              §§push(_loc6_.directionStrategy.direction);
                              if(_loc12_)
                              {
                                 addr209:
                                 §§pop().playFrameset(§§pop() + _loc7_.framesetName);
                                 if(!_loc11_)
                                 {
                                    §§goto(addr213);
                                 }
                              }
                              addr251:
                              setTimeout(this.animationComplete,_loc7_.duration * 1000,_loc6_,_loc2_);
                              if(!_loc12_)
                              {
                                 addr280:
                                 _loc6_ = null;
                                 if(!_loc11_)
                                 {
                                    §§push(delete _loc3_.dictionary[_loc2_.id]);
                                    if(_loc12_)
                                    {
                                       §§pop();
                                       if(_loc12_ || Boolean(param1))
                                       {
                                          §§push(delete _loc3_.urbieObjectDictionary[_loc2_.id]);
                                       }
                                    }
                                    §§pop();
                                    if(_loc12_)
                                    {
                                    }
                                 }
                                 _loc4_.pathwalkManager.walkerContainer.killWalker(_loc2_);
                              }
                           }
                           else
                           {
                              addr246:
                              §§push(_loc7_.framesetName);
                           }
                           §§pop().playFrameset(§§pop());
                           if(!_loc11_)
                           {
                              §§goto(addr251);
                           }
                           else
                           {
                              addr275:
                              facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,_loc6_);
                           }
                           §§goto(addr280);
                        }
                        else
                        {
                           _loc2_.pausePath();
                           if(!_loc11_)
                           {
                              §§goto(addr246);
                              §§push(_loc6_.framesetStrategy);
                           }
                        }
                        §§goto(addr263);
                     }
                     §§goto(addr169);
                     §§push("_emergency");
                  }
                  _loc2_.pausePath();
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§goto(addr193);
                  }
                  §§goto(addr280);
               }
               else if(!_loc2_.path.length)
               {
                  if(!(_loc11_ && Boolean(param1)))
                  {
                     §§goto(addr275);
                  }
                  §§goto(addr280);
               }
               addr313:
            }
            §§push(_loc6_.framesetStrategy);
            if(_loc12_)
            {
               §§push(_loc6_.directionStrategy);
               if(_loc12_ || Boolean(param1))
               {
                  §§push(§§pop().direction);
                  if(_loc12_ || Boolean(this))
                  {
                     §§push(_loc7_.framesetName);
                     if(!(_loc11_ && Boolean(_loc2_)))
                     {
                        §§pop().playFrameset(§§pop() + §§pop());
                        if(!_loc11_)
                        {
                           setTimeout(this.animationComplete,_loc7_.duration * 1000,_loc6_,_loc2_);
                           if(_loc12_)
                           {
                              §§goto(addr263);
                           }
                           else
                           {
                              §§goto(addr177);
                           }
                        }
                        §§goto(addr280);
                     }
                  }
                  §§goto(addr209);
               }
               §§goto(addr204);
            }
            §§goto(addr202);
         }
         else if(!_loc2_.path.length)
         {
            if(_loc12_ || Boolean(this))
            {
               _loc4_.removeListener(_loc2_);
               if(_loc12_)
               {
               }
               addr335:
               _loc6_ = null;
               if(!_loc11_)
               {
                  §§push(delete _loc3_.dictionary[_loc2_.id]);
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§pop();
                     if(_loc12_)
                     {
                        §§push(delete _loc3_.urbieObjectDictionary[_loc2_.id]);
                     }
                  }
                  §§pop();
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     _loc4_.pathwalkManager.walkerContainer.killWalker(_loc2_);
                  }
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,_loc6_);
            §§goto(addr335);
         }
      }
      
      private function animationComplete(param1:UrbieObject, param2:SimpleWalker) : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc5_:IntPoint = null;
         var _loc6_:IntPoint = null;
         var _loc7_:IntPoint = null;
         var _loc8_:* = 0;
         var _loc9_:Vector.<IntPoint> = null;
         var _loc10_:* = 0;
         var _loc11_:Vector.<IntPoint> = null;
         var _loc3_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc4_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         if(!(_loc13_ && Boolean(this)))
         {
            if(param1.animationStartConditions.length)
            {
               if(_loc13_)
               {
               }
               addr145:
               _loc9_ = _loc4_.pathwalkManager.terrain.map.usableTiles[param2.terrainType];
               if(_loc12_ || Boolean(this))
               {
                  _loc10_ = Math.floor(_loc9_.length * Math.random());
               }
               _loc5_ = param2.currentCell;
               _loc6_ = _loc9_[_loc10_];
               if(!(_loc13_ && Boolean(param1)))
               {
                  param2.waypoints.push(_loc5_,_loc6_);
                  if(_loc12_ || Boolean(_loc3_))
                  {
                     _loc4_.removeListener(param2);
                     if(_loc12_)
                     {
                     }
                     addr215:
                     _loc8_ = 0;
                  }
                  addr217:
                  while(true)
                  {
                     §§push(param2.path.length < 2);
                     if(!(_loc13_ && Boolean(param2)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc13_ && Boolean(param2)))
                           {
                              §§pop();
                              if(_loc12_ || Boolean(param1))
                              {
                                 while(true)
                                 {
                                    §§push(_loc8_);
                                    addr307:
                                    while(true)
                                    {
                                       §§push(§§pop() < 5);
                                    }
                                 }
                                 addr306:
                              }
                              addr317:
                              _loc7_ = new IntPoint(_loc5_.x - param2.nextCell.x,_loc5_.y - param2.nextCell.y);
                              _loc5_ = new IntPoint(_loc5_.x - _loc7_.x,_loc5_.y - _loc7_.y);
                              if(!_loc13_)
                              {
                                 param2.path.unshift(_loc5_);
                                 if(_loc12_)
                                 {
                                 }
                                 addr365:
                                 §§push(_loc4_.pathwalkManager);
                                 if(_loc12_)
                                 {
                                    addr384:
                                    §§push(§§pop().walkman);
                                    if(_loc12_ || Boolean(this))
                                    {
                                       §§pop().stopWalker(param2);
                                       addr395:
                                       if(!_loc13_)
                                       {
                                          §§push(_loc4_.pathwalkManager);
                                       }
                                    }
                                    §§pop().runPath(param2);
                                    if(_loc12_ || Boolean(this))
                                    {
                                       param2.resumePath();
                                    }
                                    §§goto(addr395);
                                 }
                                 §§goto(addr384);
                                 §§push(§§pop().walkman);
                              }
                              _loc4_.setupListener(param2);
                              if(!(_loc13_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr365);
                              }
                              §§goto(addr395);
                           }
                        }
                     }
                     while(true)
                     {
                        if(!§§pop())
                        {
                           §§goto(addr317);
                        }
                        else
                        {
                           §§push(int(Math.floor(_loc9_.length * Math.random())));
                           if(_loc12_)
                           {
                              _loc10_ = §§pop();
                              if(_loc12_ || Boolean(_loc3_))
                              {
                                 break;
                              }
                              §§goto(addr306);
                           }
                           §§goto(addr307);
                        }
                     }
                     _loc5_ = param2.currentCell;
                     _loc6_ = _loc9_[_loc10_];
                     if(!(_loc13_ && Boolean(param2)))
                     {
                        param2.waypoints.push(_loc5_,_loc6_);
                        if(!(_loc13_ && Boolean(param2)))
                        {
                           param2.path = _loc4_.pathwalkManager.terrain.calculatePath(param2,param2.terrainType);
                           if(!_loc12_)
                           {
                              continue;
                           }
                        }
                        _loc8_++;
                     }
                  }
               }
               param2.path = _loc4_.pathwalkManager.terrain.calculatePath(param2,param2.terrainType);
               if(!_loc13_)
               {
                  §§goto(addr215);
               }
               §§goto(addr217);
            }
            §§goto(addr636);
         }
         if(param1.animationStartConditions[0].onCompleteAction == CitizenConstants.ANIMATION_ACTION_REMOVE)
         {
            if(!_loc13_)
            {
               param1.animationStartConditions.shift();
               if(!(_loc13_ && Boolean(param2)))
               {
                  facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,param1);
                  if(_loc13_ && Boolean(this))
                  {
                  }
               }
               param1 = null;
               if(!_loc13_)
               {
                  §§push(delete _loc3_.dictionary[param2.id]);
                  if(!_loc13_)
                  {
                     §§pop();
                     addr121:
                     if(!(_loc13_ && Boolean(this)))
                     {
                        §§push(delete _loc3_.urbieObjectDictionary[param2.id]);
                     }
                     _loc4_.pathwalkManager.walkerContainer.killWalker(param2);
                  }
                  §§pop();
                  if(!_loc13_)
                  {
                     §§goto(addr121);
                  }
               }
            }
            addr142:
            param1.animationStartConditions.shift();
            §§goto(addr145);
         }
         else if(param1.animationStartConditions[0].onCompleteAction == CitizenConstants.ANIMATION_ACTION_GO_RANDOM)
         {
            if(!(_loc13_ && Boolean(param2)))
            {
               §§goto(addr142);
            }
            §§goto(addr145);
         }
         else if(param1.animationStartConditions[0].onCompleteAction == CitizenConstants.ANIMATION_ACTION_GO_HOME)
         {
            if(_loc12_)
            {
               param1.animationStartConditions.shift();
               if(!_loc13_)
               {
                  if(param2.home is IntPoint)
                  {
                  }
               }
            }
            _loc5_ = param2.currentCell;
            _loc6_ = param2.home;
            if(!_loc13_)
            {
               param2.waypoints.push(_loc5_,_loc6_);
               if(_loc12_)
               {
                  _loc4_.removeListener(param2);
                  if(_loc12_)
                  {
                     param2.path = _loc4_.pathwalkManager.terrain.calculatePath(param2,param2.terrainType);
                     if(_loc12_)
                     {
                     }
                  }
                  §§push(0);
                  if(!(_loc13_ && Boolean(this)))
                  {
                     _loc8_ = §§pop();
                     if(_loc13_)
                     {
                     }
                  }
                  loop4:
                  while(true)
                  {
                     §§push(§§pop() < 5);
                     loop5:
                     while(§§pop())
                     {
                        _loc11_ = _loc4_.pathwalkManager.terrain.map.usableTiles[param2.terrainType];
                        if(!(_loc13_ && Boolean(_loc3_)))
                        {
                           _loc10_ = Math.floor(_loc11_.length * Math.random());
                        }
                        _loc5_ = param2.currentCell;
                        _loc6_ = _loc11_[_loc10_];
                        if(_loc12_ || Boolean(_loc3_))
                        {
                           param2.waypoints.push(_loc5_,_loc6_);
                           if(_loc13_)
                           {
                           }
                           addr522:
                           _loc8_++;
                           while(true)
                           {
                              §§push(param2.path.length < 2);
                              if(!(_loc13_ && Boolean(param1)))
                              {
                                 if(!§§pop())
                                 {
                                    continue loop5;
                                 }
                                 if(!(_loc12_ || Boolean(param2)))
                                 {
                                    continue loop5;
                                 }
                              }
                              §§pop();
                              if(_loc13_)
                              {
                                 break loop5;
                              }
                              continue loop4;
                           }
                           addr523:
                        }
                        param2.path = _loc4_.pathwalkManager.terrain.calculatePath(param2,param2.terrainType);
                        if(_loc12_)
                        {
                           §§goto(addr522);
                        }
                        §§goto(addr523);
                     }
                     _loc7_ = new IntPoint(_loc5_.x - param2.nextCell.x,_loc5_.y - param2.nextCell.y);
                     _loc5_ = new IntPoint(_loc5_.x - _loc7_.x,_loc5_.y - _loc7_.y);
                     if(!_loc13_)
                     {
                        param2.path.unshift(_loc5_);
                        if(_loc13_ && Boolean(this))
                        {
                        }
                        addr625:
                        _loc4_.pathwalkManager.walkman.runPath(param2);
                        addr622:
                        if(_loc12_ || Boolean(this))
                        {
                           addr634:
                           param2.resumePath();
                        }
                     }
                     _loc4_.setupListener(param2);
                     if(_loc12_)
                     {
                        §§push(_loc4_.pathwalkManager);
                        if(_loc12_ || Boolean(this))
                        {
                           §§push(§§pop().walkman);
                           if(_loc12_)
                           {
                              §§pop().stopWalker(param2);
                              if(_loc12_)
                              {
                                 §§goto(addr622);
                              }
                           }
                        }
                        §§goto(addr625);
                     }
                     §§goto(addr634);
                  }
                  addr548:
               }
               while(true)
               {
                  §§goto(addr548);
               }
            }
            §§goto(addr522);
         }
         addr636:
      }
   }
}

