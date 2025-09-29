package net.bigpoint.cityrama.controller.urbies
{
   import com.baseoneonline.flash.geom.IntPoint;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalkerSetter;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.InfiniteWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.SimpleWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.StaticWalker;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.urbies.CitizensProxy;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.PreSpawnProxy;
   import net.bigpoint.cityrama.model.urbies.SpawnProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.view.field.FieldMediator;
   import net.bigpoint.util.RisingBitmap;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HandleTimerTickCommand extends SimpleCommand
   {
      private static var _nextUrbie:UrbieLifeVo;
      
      private static var _nextCar:UrbieLifeVo;
      
      private const FEWER_CITIZEN_MAXAMOUNT:int = 5;
      
      private var _urbieLifeProxy:UrbiesLifeProxy;
      
      private var _pathWalkProxy:PathWalkProxy;
      
      private var _fieldMediator:FieldMediator;
      
      private var _appModeProxy:ApplicationModeProxy;
      
      private var _citizensProxy:CitizensProxy;
      
      private var _preSpawnProxy:PreSpawnProxy;
      
      private var _citizenMaxAmount:int;
      
      public function HandleTimerTickCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:* = NaN;
         if(!(_loc8_ && _loc3_))
         {
            this._urbieLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
            if(_loc7_)
            {
               this._pathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
               if(!(_loc8_ && _loc3_))
               {
                  this._appModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
                  if(_loc8_)
                  {
                  }
                  addr79:
                  this._preSpawnProxy = facade.retrieveProxy(PreSpawnProxy.NAME) as PreSpawnProxy;
                  addr87:
                  var _loc2_:GlobalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
                  var _loc3_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                  var _loc4_:SpawnProxy = facade.retrieveProxy(SpawnProxy.NAME) as SpawnProxy;
                  if(!(_loc8_ && Boolean(this)))
                  {
                     if(_loc2_ == null)
                     {
                        if(_loc7_)
                        {
                           return;
                        }
                        addr249:
                        §§push(this.citizensDataLoaded());
                     }
                     else
                     {
                        §§push(this._citizensProxy);
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§push(§§pop().loaded);
                           if(!(_loc8_ && Boolean(this)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc7_)
                                 {
                                    §§push(this._citizensProxy);
                                    if(_loc7_)
                                    {
                                    }
                                    addr170:
                                    §§pop().startLoad();
                                    if(_loc8_)
                                    {
                                       addr302:
                                       _loc5_ = int(_loc3_.currentRunningEventQuestGfxId);
                                       if(!_loc8_)
                                       {
                                          addr305:
                                          §§push(_loc3_.currentRunningEventStepProgress);
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                             addr314:
                                             §§push(§§pop());
                                          }
                                          _loc6_ = §§pop();
                                          if(_loc7_)
                                          {
                                             addr325:
                                             this.spawnUrbie(_loc5_,_loc6_);
                                             if(_loc7_ || Boolean(param1))
                                             {
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr345);
                                 }
                                 addr173:
                                 §§goto(addr345);
                              }
                              else
                              {
                                 §§push(this.minimumRoadAvailable());
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                          return;
                                       }
                                       addr229:
                                       §§push(this.isNormalMode());
                                       if(!(_loc8_ && Boolean(_loc2_)))
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc7_ || Boolean(param1))
                                             {
                                                return;
                                             }
                                             §§goto(addr305);
                                          }
                                          else
                                          {
                                             §§goto(addr249);
                                          }
                                          §§goto(addr345);
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.fieldReady());
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr193);
                        }
                        §§push(§§pop().loading);
                        if(_loc7_)
                        {
                           if(!§§pop())
                           {
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 §§goto(addr170);
                                 §§push(this._citizensProxy);
                              }
                              else
                              {
                                 §§goto(addr226);
                              }
                           }
                           §§goto(addr173);
                        }
                        else
                        {
                           addr193:
                           if(!§§pop())
                           {
                              if(!_loc8_)
                              {
                                 return;
                              }
                              addr219:
                              §§push(this.shouldSpawnMore());
                              if(_loc7_)
                              {
                              }
                           }
                           else
                           {
                              §§push(_loc4_.enabled);
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 if(!§§pop())
                                 {
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       return;
                                    }
                                    §§goto(addr325);
                                 }
                                 else
                                 {
                                    §§goto(addr219);
                                 }
                                 §§goto(addr345);
                              }
                           }
                           if(!§§pop())
                           {
                              if(!_loc8_)
                              {
                                 addr226:
                                 return;
                              }
                              §§goto(addr305);
                           }
                           else
                           {
                              §§goto(addr229);
                           }
                           addr345:
                           return;
                        }
                        §§goto(addr170);
                     }
                     if(§§pop())
                     {
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(this._preSpawnProxy.queLength);
                           if(_loc7_)
                           {
                              if(!§§pop())
                              {
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr305);
                              }
                              else
                              {
                                 this.spawnUrbieQue();
                              }
                           }
                           §§goto(addr302);
                        }
                        §§push(0);
                        if(_loc7_)
                        {
                           _loc5_ = §§pop();
                           if(_loc7_)
                           {
                              §§push(0);
                              if(_loc7_)
                              {
                              }
                           }
                           §§goto(addr302);
                        }
                        §§push(§§pop());
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           _loc6_ = §§pop();
                           if(!_loc8_)
                           {
                              if(_loc3_ != null)
                              {
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr302);
                                 }
                              }
                           }
                           §§goto(addr325);
                        }
                        §§goto(addr314);
                     }
                     §§goto(addr170);
                  }
                  this.spawnCarCitizen(_loc5_,_loc6_);
                  if(_loc8_)
                  {
                  }
                  §§goto(addr170);
               }
            }
            this._citizensProxy = facade.retrieveProxy(CitizensProxy.NAME) as CitizensProxy;
            if(_loc8_)
            {
            }
            §§goto(addr79);
         }
         this._fieldMediator = facade.retrieveMediator(FieldMediator.NAME) as FieldMediator;
         if(!_loc8_)
         {
            §§goto(addr79);
         }
         §§goto(addr87);
      }
      
      private function spawnUrbieQue() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:UrbieLifeVo = null;
         var _loc2_:Vector.<IntPoint> = null;
         var _loc3_:IntPoint = null;
         var _loc4_:* = 0;
         var _loc5_:Number = NaN;
         var _loc6_:IWalkerSetter = null;
         var _loc7_:* = 0;
         loop0:
         while(true)
         {
            §§push(this._preSpawnProxy.queLength);
            while(§§pop())
            {
               §§push(this._citizenMaxAmount);
               if(_loc8_ || Boolean(_loc3_))
               {
                  if(§§pop() == this._pathWalkProxy.pathwalkManager.walkerContainer.walkers.length)
                  {
                     if(!_loc8_)
                     {
                        break;
                     }
                     _loc6_ = this._pathWalkProxy.pathwalkManager.walkerContainer.walkers.shift() as IWalkerSetter;
                     _loc6_.pausePath();
                     if(_loc8_)
                     {
                        _loc6_.pathComplete();
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           this._pathWalkProxy.pathwalkManager.walkerContainer.killWalker(_loc6_);
                        }
                     }
                  }
                  _loc1_ = new UrbieLifeVo(this._preSpawnProxy.nextUrbie());
                  _loc6_ = new InfiniteWalker(_loc1_.id,_loc1_.config.terrain);
                  _loc2_ = this._pathWalkProxy.pathwalkManager.terrain.map.usableTiles[_loc6_.terrainType];
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     §§push(0);
                     if(!_loc9_)
                     {
                        _loc4_ = §§pop();
                        if(_loc8_)
                        {
                           while(true)
                           {
                              §§push(_loc4_);
                              if(_loc8_ || Boolean(_loc1_))
                              {
                              }
                              break;
                           }
                           addr179:
                           _loc5_ = §§pop();
                           addr161:
                           if(!_loc9_)
                           {
                              _loc6_.speed = this._pathWalkProxy.pathwalkManager.terrain.tileSize / _loc5_;
                              addr183:
                              if(_loc9_ && Boolean(_loc3_))
                              {
                                 continue loop0;
                              }
                           }
                           addr161:
                        }
                        while(true)
                        {
                           _loc3_ = _loc2_[_loc7_];
                           if(_loc8_)
                           {
                              _loc6_.waypoints.push(_loc3_);
                              if(_loc9_ && Boolean(this))
                              {
                              }
                              §§goto(addr161);
                           }
                           _loc4_++;
                           §§goto(addr161);
                        }
                        addr142:
                     }
                     while(true)
                     {
                        if(§§pop() >= 2)
                        {
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§push(2);
                           }
                           §§goto(addr183);
                        }
                        else
                        {
                           §§push(int(Math.floor(_loc2_.length * Math.random())));
                           if(_loc8_)
                           {
                              _loc7_ = §§pop();
                              if(_loc8_)
                              {
                                 §§goto(addr142);
                              }
                              §§goto(addr183);
                           }
                        }
                        §§goto(addr179);
                     }
                  }
                  this._urbieLifeProxy.addUrbie(_loc1_);
                  if(_loc8_)
                  {
                     this._pathWalkProxy.addWalker(_loc6_);
                  }
                  continue loop0;
               }
            }
            return;
         }
      }
      
      private function fieldReady() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._fieldMediator);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr71);
               }
               §§push(this._fieldMediator);
            }
            if(!§§pop().isoScene)
            {
               if(!_loc2_)
               {
                  §§push(false);
                  if(_loc1_)
                  {
                     §§goto(addr71);
                  }
               }
               §§goto(addr73);
            }
            addr73:
            return §§pop();
            §§push(true);
         }
         §§push(false);
         if(!_loc2_)
         {
            return §§pop();
         }
         addr71:
         return §§pop();
      }
      
      private function isNormalMode() : Boolean
      {
         return this._appModeProxy.mode == ApplicationModeProxy.MODE_NORMAL;
      }
      
      private function minimumRoadAvailable() : Boolean
      {
         return this._pathWalkProxy.pathwalkManager.terrain.map.usableTiles[Terrain.TYPE_ALL_TERRAINS].length > 4;
      }
      
      private function shouldSpawnMore() : Boolean
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:SimpleWalker = null;
         var _loc4_:PlayerResourceProxy = null;
         if(!_loc7_)
         {
            §§push(this._preSpawnProxy.queLength);
            if(_loc8_)
            {
               if(§§pop())
               {
                  if(_loc8_ || Boolean(this))
                  {
                     return true;
                  }
               }
            }
            §§goto(addr48);
         }
         addr48:
         var _loc1_:* = §§pop();
         if(_loc8_ || _loc2_)
         {
            if(OptionsGlobalVariables.getInstance().normalCitizenAmount)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
               }
            }
            else
            {
               this._citizenMaxAmount = this.FEWER_CITIZEN_MAXAMOUNT;
            }
            §§goto(addr105);
         }
         _loc4_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(_loc8_)
         {
            this._citizenMaxAmount = Math.min(46 * (1 - Math.pow(2,-0.01 * _loc1_)),_loc4_.population);
         }
         addr105:
         var _loc2_:* = 0;
         for each(_loc3_ in this._pathWalkProxy.pathwalkManager.walkerContainer.walkers)
         {
            if(!_loc7_)
            {
               if(_loc3_ is StaticWalker)
               {
                  continue;
               }
               if(!(_loc8_ || Boolean(_loc3_)))
               {
                  continue;
               }
            }
            §§push(_loc2_);
            if(_loc8_ || Boolean(_loc2_))
            {
               §§push(§§pop() + 1);
               if(_loc7_)
               {
               }
               addr156:
               _loc2_ = §§pop();
               continue;
            }
            §§goto(addr156);
            §§push(§§pop());
         }
         int(this._pathWalkProxy.pathwalkManager.terrain.map.usableTiles[Terrain.TYPE_ALL_TERRAINS].length);
         return _loc2_ < this._citizenMaxAmount - 1;
      }
      
      private function citizensDataLoaded() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._citizensProxy.xml == null);
         if(!(_loc1_ && _loc1_))
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      private function spawnUrbie(param1:int, param2:Number) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc6_:IntPoint = null;
         var _loc8_:* = NaN;
         var _loc10_:RisingBitmap = null;
         var _loc11_:int = 0;
         var _loc12_:* = 0;
         var _loc13_:IGameObjectVo = null;
         if(!(_loc15_ && Boolean(param1)))
         {
            if(_nextUrbie == null)
            {
               if(_loc14_ || Boolean(param1))
               {
                  _nextUrbie = this._urbieLifeProxy.randomCitizen(param1,param2);
               }
            }
         }
         var _loc3_:InfiniteWalker = new InfiniteWalker(_nextUrbie.id,_nextUrbie.config.terrain);
         if(_loc14_)
         {
            _nextUrbie.walker = _loc3_;
         }
         var _loc4_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc5_:Vector.<IntPoint> = this._pathWalkProxy.pathwalkManager.terrain.map.usableTiles[_loc3_.terrainType];
         §§push(Boolean(_loc5_));
         if(!(_loc15_ && Boolean(param2)))
         {
            if(§§pop())
            {
               if(_loc14_ || Boolean(_loc3_))
               {
                  §§pop();
                  addr124:
                  if(_loc14_ || Boolean(_loc3_))
                  {
                     §§push(Boolean(_loc5_.length));
                  }
                  loop0:
                  while(true)
                  {
                     §§push(_loc11_);
                     while(true)
                     {
                        if(§§pop() < 10)
                        {
                           §§push(int(Math.floor(_loc5_.length * Math.random())));
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              _loc12_ = §§pop();
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 _loc6_ = _loc5_[_loc12_];
                                 _loc13_ = _loc4_.getGameObjectByCuboid(new Cuboid(_loc6_.x,_loc6_.y,1,1,1,0));
                                 §§push(_loc13_ is IPlaneObjectVo);
                                 if(!(_loc15_ && Boolean(param1)))
                                 {
                                    if(§§pop())
                                    {
                                       addr211:
                                       if(_loc14_ || Boolean(param2))
                                       {
                                          §§push((_loc13_ as IPlaneObjectVo).isConnectedToStreet);
                                       }
                                       if(_loc3_.waypoints.length == 2)
                                       {
                                          if(_loc14_)
                                          {
                                             addr218:
                                             break;
                                          }
                                          continue loop0;
                                       }
                                    }
                                    addr219:
                                    _loc11_++;
                                    continue loop0;
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc14_ || Boolean(_loc3_))
                                    {
                                       _loc3_.waypoints.push(_loc6_);
                                       if(!_loc15_)
                                       {
                                          §§goto(addr211);
                                       }
                                    }
                                    §§goto(addr218);
                                 }
                                 §§goto(addr219);
                              }
                              break;
                           }
                           continue;
                        }
                        if(!_loc15_)
                        {
                           break;
                        }
                        §§push(2.5);
                        if(_loc14_)
                        {
                           §§push(§§pop());
                        }
                        var _loc7_:* = §§pop();
                        if(_loc14_ || Boolean(param2))
                        {
                           _loc3_.speed = this._pathWalkProxy.pathwalkManager.terrain.tileSize / _loc7_;
                        }
                        var _loc9_:GlobalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
                        §§push(_loc9_.happinessPercental);
                        if(_loc14_)
                        {
                           §§push(-0.66);
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              if(§§pop() <= §§pop())
                              {
                                 if(!_loc15_)
                                 {
                                    §§push(Math.random());
                                    if(!(_loc15_ && Boolean(this)))
                                    {
                                       _loc8_ = §§pop();
                                       if(_loc14_)
                                       {
                                          _loc3_.speed = this._pathWalkProxy.pathwalkManager.terrain.tileSize / 3.5;
                                          if(_loc14_ || Boolean(this))
                                          {
                                          }
                                          addr325:
                                          _loc10_ = new RisingBitmap("citizens_ui_icons","citizens_ui_icons","Citizen_Icons_sadmood");
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             _nextUrbie.icon = _loc10_;
                                          }
                                          addr405:
                                          this._urbieLifeProxy.addUrbie(_nextUrbie);
                                          if(_loc14_)
                                          {
                                             this._pathWalkProxy.addWalker(_loc3_);
                                             if(_loc15_)
                                             {
                                             }
                                          }
                                          addr417:
                                          _nextUrbie = null;
                                          addr342:
                                       }
                                       §§push(_loc8_);
                                       if(!_loc14_)
                                       {
                                          addr347:
                                          §§push(0.66);
                                          if(!(_loc15_ && Boolean(param2)))
                                          {
                                             addr355:
                                             if(§§pop() >= §§pop())
                                             {
                                                if(_loc14_ || Boolean(this))
                                                {
                                                   §§push(Math.random());
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   addr377:
                                                   if(§§pop() <= 0.25)
                                                   {
                                                      if(_loc15_)
                                                      {
                                                      }
                                                      §§goto(addr417);
                                                   }
                                                }
                                                _loc10_ = new RisingBitmap("citizens_ui_icons","citizens_ui_icons","Citizen_Icons_happymood");
                                                if(_loc14_ || Boolean(param2))
                                                {
                                                   _nextUrbie.icon = _loc10_;
                                                }
                                             }
                                             §§goto(addr405);
                                          }
                                       }
                                       addr376:
                                       _loc8_ = §§pop();
                                       §§goto(addr377);
                                    }
                                 }
                                 §§goto(addr420);
                              }
                              §§push(_loc9_.happinessPercental);
                              if(_loc14_)
                              {
                                 §§goto(addr347);
                              }
                              §§push(§§pop());
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§goto(addr376);
                              }
                              §§goto(addr377);
                           }
                           addr317:
                           if(§§pop() <= §§pop())
                           {
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§goto(addr325);
                              }
                              addr420:
                              return;
                           }
                           §§goto(addr342);
                        }
                        §§push(0.25);
                        if(!_loc15_)
                        {
                           §§goto(addr317);
                        }
                        else
                        {
                           §§goto(addr355);
                        }
                     }
                     addr225:
                     if(_loc3_.waypoints.length != 2)
                     {
                        if(_loc14_ || Boolean(param1))
                        {
                           return;
                        }
                     }
                     §§goto(addr238);
                  }
               }
            }
         }
         if(§§pop())
         {
            if(!(_loc15_ && Boolean(this)))
            {
               _loc11_ = 0;
            }
            §§goto(addr124);
         }
         §§goto(addr225);
      }
      
      private function spawnCarCitizen(param1:int, param2:Number) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc5_:IntPoint = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:* = NaN;
         var _loc10_:GlobalBalanceProxy = null;
         var _loc11_:RisingBitmap = null;
         var _loc12_:* = 0;
         var _loc13_:IGameObjectVo = null;
         if(!_loc14_)
         {
            if(_nextCar == null)
            {
               if(_loc15_ || Boolean(this))
               {
               }
            }
            addr53:
            var _loc3_:InfiniteWalker = new InfiniteWalker(_nextCar.id,_nextCar.config.terrain);
            if(!(_loc14_ && Boolean(param2)))
            {
               _nextCar.walker = _loc3_;
            }
            var _loc4_:Vector.<IntPoint> = this._pathWalkProxy.pathwalkManager.terrain.map.usableTiles[_loc3_.terrainType];
            var _loc6_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            if(!(_loc14_ && Boolean(_loc3_)))
            {
               §§push(Boolean(_loc4_));
               if(!(_loc14_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc15_)
                     {
                        §§pop();
                        if(_loc14_ && Boolean(_loc3_))
                        {
                        }
                        addr125:
                        _loc7_ = 0;
                        loop0:
                        while(true)
                        {
                           §§push(_loc7_);
                           while(§§pop() < 2)
                           {
                              §§push(int(Math.floor(_loc4_.length * Math.random())));
                              if(_loc15_ || Boolean(param1))
                              {
                                 _loc12_ = §§pop();
                                 if(_loc15_)
                                 {
                                    _loc5_ = _loc4_[_loc12_];
                                    _loc13_ = _loc6_.getGameObjectByCuboid(new Cuboid(_loc5_.x,_loc5_.y,1,1,1,0));
                                    §§push(_loc13_ is IPlaneObjectVo);
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       if(§§pop())
                                       {
                                          addr253:
                                          if(_loc15_ || Boolean(param2))
                                          {
                                             §§push((_loc13_ as IPlaneObjectVo).isConnectedToStreet);
                                          }
                                          _loc8_ = 1;
                                          if(_loc15_)
                                          {
                                             _loc3_.speed = this._pathWalkProxy.pathwalkManager.terrain.tileSize / _loc8_;
                                          }
                                          addr267:
                                          _loc10_ = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
                                          §§push(_loc10_.energyPercental);
                                          if(_loc15_)
                                          {
                                             §§push(-0.66);
                                             if(!_loc14_)
                                             {
                                                if(§§pop() <= §§pop())
                                                {
                                                   if(!_loc14_)
                                                   {
                                                      _loc3_.speed = this._pathWalkProxy.pathwalkManager.terrain.tileSize / 1.5;
                                                      if(_loc15_ || Boolean(_loc3_))
                                                      {
                                                         §§push(Math.random());
                                                         if(!(_loc14_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc15_ || Boolean(_loc3_))
                                                            {
                                                               _loc9_ = §§pop();
                                                               if(_loc15_ || Boolean(this))
                                                               {
                                                               }
                                                               addr380:
                                                               addr381:
                                                               if(§§pop() <= 0.25)
                                                               {
                                                                  if(_loc15_ || Boolean(param2))
                                                                  {
                                                                     addr389:
                                                                     _loc11_ = new RisingBitmap("citizens_ui_icons","citizens_ui_icons","Citizen_Icons_highenergy");
                                                                     if(!(_loc14_ && Boolean(param1)))
                                                                     {
                                                                        _nextCar.icon = _loc11_;
                                                                     }
                                                                  }
                                                                  §§goto(addr433);
                                                               }
                                                               §§goto(addr413);
                                                            }
                                                            addr335:
                                                            if(§§pop() <= §§pop())
                                                            {
                                                               if(_loc15_)
                                                               {
                                                                  _loc11_ = new RisingBitmap("citizens_ui_icons","citizens_ui_icons","Citizen_Icons_lowenergy");
                                                                  if(!_loc14_)
                                                                  {
                                                                     _nextCar.icon = _loc11_;
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr389);
                                                               }
                                                               §§goto(addr413);
                                                            }
                                                            addr413:
                                                            this._urbieLifeProxy.addUrbie(_nextCar);
                                                            if(_loc15_)
                                                            {
                                                            }
                                                            _nextCar = null;
                                                            §§goto(addr433);
                                                         }
                                                         else
                                                         {
                                                            addr360:
                                                            §§push(0.66);
                                                            if(_loc15_)
                                                            {
                                                            }
                                                         }
                                                         addr379:
                                                         _loc9_ = §§pop();
                                                         §§goto(addr380);
                                                      }
                                                      addr366:
                                                      §§push(Math.random());
                                                      if(_loc15_ || Boolean(this))
                                                      {
                                                      }
                                                      §§goto(addr380);
                                                   }
                                                   this._pathWalkProxy.addWalker(_loc3_);
                                                   if(_loc15_ || Boolean(param1))
                                                   {
                                                      §§goto(addr380);
                                                   }
                                                   §§goto(addr433);
                                                }
                                                else
                                                {
                                                   §§push(_loc10_.energyPercental);
                                                   if(!(_loc14_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr360);
                                                   }
                                                }
                                                §§push(§§pop());
                                                if(_loc15_)
                                                {
                                                   §§goto(addr379);
                                                }
                                                §§goto(addr381);
                                             }
                                             if(§§pop() >= §§pop())
                                             {
                                                if(!_loc14_)
                                                {
                                                   §§goto(addr366);
                                                }
                                                §§goto(addr433);
                                             }
                                             §§goto(addr380);
                                          }
                                          §§push(0.25);
                                          if(_loc15_ || Boolean(param1))
                                          {
                                             §§goto(addr335);
                                          }
                                          else
                                          {
                                             §§goto(addr379);
                                          }
                                       }
                                       addr222:
                                       _loc7_++;
                                       if(!(_loc14_ && Boolean(param2)))
                                       {
                                          continue loop0;
                                       }
                                       §§goto(addr267);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc15_ || Boolean(_loc3_))
                                       {
                                          _loc3_.waypoints.push(_loc5_);
                                          if(!_loc15_)
                                          {
                                             continue loop0;
                                          }
                                       }
                                       if(_loc3_.waypoints.length == 2)
                                       {
                                          if(_loc15_ || Boolean(param1))
                                          {
                                             break;
                                          }
                                       }
                                       §§goto(addr253);
                                    }
                                    §§goto(addr222);
                                 }
                                 break;
                              }
                           }
                           if(_loc3_.waypoints.length != 2)
                           {
                              if(!(_loc14_ && Boolean(_loc3_)))
                              {
                                 return;
                              }
                           }
                           §§goto(addr253);
                        }
                     }
                  }
               }
               §§goto(addr122);
            }
            addr122:
            if(§§pop())
            {
               if(_loc15_)
               {
               }
               §§goto(addr125);
            }
            addr433:
            return;
            §§push(Boolean(_loc4_.length));
         }
         _nextCar = this._urbieLifeProxy.randomCar(param1,param2);
         §§goto(addr53);
      }
   }
}

