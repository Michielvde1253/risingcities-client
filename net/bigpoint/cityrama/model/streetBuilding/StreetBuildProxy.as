package net.bigpoint.cityrama.model.streetBuilding
{
   import com.baseoneonline.flash.geom.IntPoint;
   import com.greensock.TweenMax;
   import flash.geom.Rectangle;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapePointDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.factory.GameObjectFactory;
   import net.bigpoint.cityrama.view.field.ui.components.factory.ServerTagToClassSelector;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.interfaces.IMatrixObject3D;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import net.bigpoint.util.Polygon;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class StreetBuildProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "StreetBuildProxy";
      
      private static const GROUND_FREE:int = 1;
      
      private static const GROUND_IRRELEVANT:int = -1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "StreetBuildProxy";
         if(_loc1_)
         {
            GROUND_FREE = 1;
            if(_loc2_ && _loc2_)
            {
            }
            addr42:
            GROUND_IRRELEVANT = -1;
         }
         §§goto(addr45);
      }
      
      private static const GROUND_LOCKED:int = 2;
      
      if(_loc1_)
      {
         §§goto(addr42);
      }
      addr45:
      
      private var _from:Cuboid;
      
      private var _to:Cuboid;
      
      private var _temporaryAdded:Vector.<IPlaneObject>;
      
      private var _streetObjectPool:Vector.<IPlaneObject>;
      
      private var _terrain:Terrain;
      
      private var _timerProxy:TimerProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _factory:GameObjectFactory;
      
      private var _configContainer:ConfigPlayfieldItemDTO;
      
      private var _costs:int;
      
      private var _resources:int = 0;
      
      private var _isAnimating:Boolean;
      
      private var _skipAnimation:Boolean;
      
      private var _delayedBuildCalls:Vector.<TweenMax>;
      
      private var _delayedFloaterCalls:Vector.<TweenMax>;
      
      public function StreetBuildProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._temporaryAdded = new Vector.<IPlaneObject>();
            if(_loc2_ && Boolean(this))
            {
            }
            addr71:
            super(NAME);
            §§goto(addr74);
         }
         this._streetObjectPool = new Vector.<IPlaneObject>();
         if(_loc1_ || _loc1_)
         {
            this._terrain = new Terrain();
            if(_loc2_ && Boolean(this))
            {
            }
            addr74:
            return;
         }
         §§goto(addr71);
      }
      
      private static function chooseTexture(param1:StreetObject) : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 2144
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      private static function chooseColor(param1:IPlaneObject, param2:int, param3:Number, param4:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            if(!isPlaneBuildable(param2,param3,param4))
            {
               if(!(_loc5_ && StreetBuildProxy))
               {
                  TweenMax.to(param1.container,0,{"colorTransform":{
                     "tint":16711680,
                     "tintAmount":0.5
                  }});
                  if(_loc5_)
                  {
                  }
               }
            }
            else
            {
               TweenMax.to(param1.container,0,{"colorTransform":{
                  "tint":3407616,
                  "tintAmount":0.5
               }});
            }
         }
      }
      
      private static function isPlaneBuildable(param1:int, param2:Number, param3:Number) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1 + 1);
         if(_loc5_ || Boolean(param1))
         {
            §§goto(addr36);
         }
         addr36:
         §§push(param3);
         if(_loc5_)
         {
            §§push(§§pop() * §§pop());
         }
         §§push(§§pop() > §§pop());
         if(_loc5_)
         {
            §§push(!§§pop());
         }
         param2;
         return §§pop();
      }
      
      override public function onRegister() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:FilePreloadServiceProxy = facade.retrieveProxy(FilePreloadServiceProxy.NAME) as FilePreloadServiceProxy;
         var _loc2_:FileRuntimeLoadServiceProxy = facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME) as FileRuntimeLoadServiceProxy;
         if(!(_loc4_ && Boolean(this)))
         {
            this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
            if(!_loc4_)
            {
               this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
         }
         this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr85);
         }
         addr85:
         this._factory = new GameObjectFactory(_loc1_.service,_loc2_.service,this._gameConfigProxy.config.tags);
      }
      
      public function updateTerrain(param1:Vector.<ConfigGroundRestrictionDTO>) : void
      {
         var _loc37_:Boolean = false;
         var _loc38_:Boolean = true;
         var _loc5_:ConfigGroundRestrictionDTO = null;
         var _loc6_:* = 0;
         var _loc11_:ConfigGroundRestrictionDTO = null;
         var _loc12_:IObject3D = null;
         var _loc13_:Vector.<String> = null;
         var _loc14_:* = 0;
         var _loc15_:ConfigGroundRestrictionShapeDTO = null;
         var _loc16_:Array = null;
         var _loc17_:ConfigGroundRestrictionShapePointDTO = null;
         var _loc18_:Polygon = null;
         var _loc19_:* = 0;
         var _loc20_:* = 0;
         var _loc21_:* = 0;
         var _loc22_:* = 0;
         var _loc23_:IMatrixObject3D = null;
         var _loc24_:* = 0;
         var _loc25_:* = 0;
         var _loc26_:* = 0;
         var _loc27_:* = 0;
         var _loc28_:* = 0;
         var _loc29_:ExpansionFieldObject = null;
         var _loc30_:* = 0;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:RestrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
         if(!(_loc37_ && Boolean(this)))
         {
            this._terrain.tileSize = this._playfieldProxy.tileSize;
         }
         var _loc4_:* = false;
         for each(_loc5_ in param1)
         {
            if(!(_loc38_ || Boolean(this)))
            {
               continue;
            }
            §§push(_loc4_);
            if(!_loc37_)
            {
               §§push(§§pop());
               if(!_loc37_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc37_ && Boolean(param1)))
                     {
                        §§pop();
                        if(_loc38_ || Boolean(param1))
                        {
                           §§push(_loc5_.whiteList);
                           if(_loc37_ && Boolean(param1))
                           {
                           }
                           addr159:
                           _loc4_ = §§pop();
                        }
                        continue;
                     }
                  }
               }
               addr158:
               §§goto(addr159);
               §§push(§§pop());
            }
            §§push(§§pop());
            if(!(_loc37_ && Boolean(param1)))
            {
               §§goto(addr158);
            }
            §§goto(addr159);
         }
         if(_loc38_ || Boolean(_loc3_))
         {
            §§goto(addr188);
         }
         if(_loc4_)
         {
            if(!_loc37_)
            {
               §§push(GROUND_LOCKED);
               if(!_loc37_)
               {
                  §§goto(addr187);
               }
               addr188:
               §§push(GROUND_FREE);
               if(_loc38_)
               {
                  §§push(§§pop());
                  if(!_loc37_)
                  {
                     _loc6_ = §§pop();
                     if(_loc37_)
                     {
                     }
                     §§goto(addr189);
                  }
                  addr187:
                  §§push(§§pop());
               }
               _loc6_ = §§pop();
               §§goto(addr189);
            }
         }
         addr189:
         var _loc7_:Rectangle = this._playfieldProxy.maxPlayFieldSize;
         var _loc8_:Rectangle = this._playfieldProxy.maxUsablePlayfieldSize;
         var _loc9_:Array = [];
         var _loc10_:int = 0;
         if(_loc38_)
         {
            loop1:
            while(true)
            {
               §§push(_loc10_);
               if(_loc38_ || Boolean(param1))
               {
                  if(§§pop() >= _loc7_.height)
                  {
                     if(_loc38_)
                     {
                        addr385:
                        §§push(0);
                        if(_loc37_)
                        {
                        }
                        addr753:
                        var _loc31_:* = §§pop();
                        if(!(_loc37_ && Boolean(this)))
                        {
                           addr761:
                           var _loc32_:* = _loc2_.objectList;
                           addr1085:
                           for each(_loc12_ in _loc32_)
                           {
                              if(_loc12_ is IMatrixObject3D)
                              {
                                 _loc23_ = _loc12_ as IMatrixObject3D;
                                 if(!_loc37_)
                                 {
                                    §§push(_loc12_ is IPlaneObject);
                                    if(_loc38_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop());
                                       if(_loc38_ || Boolean(_loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(!(_loc37_ && Boolean(_loc3_)))
                                             {
                                                §§pop();
                                                if(_loc38_)
                                                {
                                                   §§push(Boolean((_loc12_ as IPlaneObject).objectVo.configPlayfieldItemVo.destroyable));
                                                   if(_loc38_)
                                                   {
                                                   }
                                                   addr930:
                                                   if(§§pop())
                                                   {
                                                      if(_loc38_ || Boolean(_loc2_))
                                                      {
                                                         _loc29_ = _loc12_ as ExpansionFieldObject;
                                                         §§push(int(_loc29_.billboardObjectVo.matrix3dCoordinates.height));
                                                         if(!(_loc37_ && Boolean(_loc2_)))
                                                         {
                                                            _loc24_ = §§pop();
                                                            if(_loc38_)
                                                            {
                                                               §§push(int(_loc29_.billboardObjectVo.matrix3dCoordinates.width));
                                                               if(_loc38_)
                                                               {
                                                                  _loc25_ = §§pop();
                                                                  if(_loc38_ || Boolean(this))
                                                                  {
                                                                     §§push(int(_loc29_.billboardObjectVo.matrix3dCoordinates.top));
                                                                     if(_loc38_)
                                                                     {
                                                                        _loc26_ = §§pop();
                                                                        if(_loc38_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  §§push(int(_loc29_.billboardObjectVo.matrix3dCoordinates.left));
                                                               }
                                                            }
                                                         }
                                                         _loc27_ = §§pop();
                                                      }
                                                      addr1024:
                                                   }
                                                   §§push(_loc26_);
                                                   if(_loc38_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc38_)
                                                      {
                                                         addr1000:
                                                         _loc28_ = §§pop();
                                                         if(_loc38_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      addr1018:
                                                      §§push(§§pop());
                                                      if(!_loc37_)
                                                      {
                                                         addr1021:
                                                         _loc30_ = §§pop();
                                                         if(!_loc37_)
                                                         {
                                                            §§goto(addr1024);
                                                         }
                                                      }
                                                   }
                                                   §§push(_loc27_);
                                                   if(!_loc37_)
                                                   {
                                                      §§push(_loc25_);
                                                      if(_loc38_)
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc38_ || Boolean(this))
                                                         {
                                                            if(§§pop() >= §§pop())
                                                            {
                                                               if(!(_loc37_ && Boolean(_loc2_)))
                                                               {
                                                                  _loc28_++;
                                                                  if(_loc38_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                               addr1080:
                                                               §§push(_loc28_);
                                                               §§push(_loc26_);
                                                            }
                                                            _loc9_[_loc28_][_loc30_] = GROUND_LOCKED;
                                                            if(!(_loc37_ && Boolean(this)))
                                                            {
                                                               _loc30_++;
                                                               if(_loc38_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         addr1084:
                                                         if(§§pop() >= §§pop())
                                                         {
                                                         }
                                                         §§push(_loc27_);
                                                         if(_loc38_ || Boolean(this))
                                                         {
                                                            §§goto(addr1018);
                                                         }
                                                         §§goto(addr1021);
                                                      }
                                                      addr1083:
                                                      §§goto(addr1084);
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§goto(addr1083);
                                                   §§push(_loc24_);
                                                }
                                                §§goto(addr1080);
                                             }
                                             addr838:
                                             if(!§§pop())
                                             {
                                                if(!(_loc37_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc23_.fieldMatrixObject3dVo);
                                                   if(_loc38_ || Boolean(_loc2_))
                                                   {
                                                      §§push(int(§§pop().matrixCoordinates.height));
                                                      if(!(_loc37_ && Boolean(this)))
                                                      {
                                                         _loc24_ = §§pop();
                                                         if(_loc38_ || Boolean(param1))
                                                         {
                                                            §§push(_loc23_.fieldMatrixObject3dVo);
                                                            if(_loc38_)
                                                            {
                                                            }
                                                            addr919:
                                                            §§push(int(§§pop().matrixCoordinates.left));
                                                            if(!_loc37_)
                                                            {
                                                               _loc27_ = §§pop();
                                                               if(_loc38_)
                                                               {
                                                                  §§goto(addr930);
                                                                  §§push(_loc12_ is ExpansionFieldObject);
                                                               }
                                                            }
                                                            §§goto(addr1021);
                                                         }
                                                      }
                                                      §§goto(addr1000);
                                                   }
                                                   §§push(int(§§pop().matrixCoordinates.width));
                                                   if(_loc38_ || Boolean(_loc3_))
                                                   {
                                                      _loc25_ = §§pop();
                                                      if(_loc38_ || Boolean(this))
                                                      {
                                                         §§push(_loc23_.fieldMatrixObject3dVo);
                                                         if(_loc38_ || Boolean(param1))
                                                         {
                                                            §§push(int(§§pop().matrixCoordinates.top));
                                                            if(_loc38_)
                                                            {
                                                               _loc26_ = §§pop();
                                                               if(!(_loc37_ && Boolean(this)))
                                                               {
                                                                  §§push(_loc23_.fieldMatrixObject3dVo);
                                                               }
                                                               §§goto(addr1024);
                                                            }
                                                            §§goto(addr1000);
                                                         }
                                                         §§goto(addr919);
                                                      }
                                                   }
                                                   §§goto(addr1021);
                                                }
                                                §§goto(addr1080);
                                             }
                                          }
                                          §§push(§§pop());
                                       }
                                       if(!§§pop())
                                       {
                                          if(_loc37_)
                                          {
                                          }
                                          §§goto(addr930);
                                       }
                                       §§goto(addr838);
                                    }
                                    §§pop();
                                    if(!_loc37_)
                                    {
                                       §§push(_loc12_ is PlayfieldSwitchFieldObject);
                                       if(!(_loc37_ && Boolean(_loc3_)))
                                       {
                                          §§goto(addr838);
                                       }
                                       §§goto(addr930);
                                    }
                                    §§goto(addr1024);
                                 }
                                 §§push(_loc30_);
                                 if(!(_loc37_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr930);
                                 }
                                 §§goto(addr1080);
                              }
                              §§goto(addr1085);
                           }
                           addr1087:
                        }
                     }
                     addr752:
                     §§goto(addr753);
                     §§push(0);
                  }
                  else
                  {
                     _loc9_[_loc10_] = [];
                     if(_loc38_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(!(_loc37_ && Boolean(param1)))
                        {
                           _loc14_ = §§pop();
                           if(_loc38_)
                           {
                              loop2:
                              while(true)
                              {
                                 §§push(_loc14_);
                                 if(!_loc37_)
                                 {
                                    addr323:
                                    loop3:
                                    while(true)
                                    {
                                       if(§§pop() < _loc7_.width)
                                       {
                                          §§push(_loc10_);
                                          if(!(_loc37_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() < _loc8_.y);
                                             if(_loc38_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc37_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      addr302:
                                                      if(!_loc37_)
                                                      {
                                                         §§pop();
                                                         if(!_loc37_)
                                                         {
                                                            §§push(_loc10_);
                                                            if(_loc37_ && Boolean(_loc2_))
                                                            {
                                                               continue;
                                                            }
                                                            §§push(§§pop() >= _loc8_.y + _loc8_.height);
                                                            if(_loc38_ || Boolean(this))
                                                            {
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr385);
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§pop());
                                                         addr303:
                                                         while(!§§pop())
                                                         {
                                                            if(!_loc37_)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§pop();
                                                                  if(_loc38_)
                                                                  {
                                                                  }
                                                                  addr353:
                                                                  while(true)
                                                                  {
                                                                     _loc14_++;
                                                                     if(_loc38_ || Boolean(_loc3_))
                                                                     {
                                                                        continue loop2;
                                                                     }
                                                                  }
                                                               }
                                                               addr306:
                                                            }
                                                         }
                                                         break loop3;
                                                      }
                                                      addr302:
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc37_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr303);
                                                }
                                                if(!§§pop())
                                                {
                                                   if(!_loc37_)
                                                   {
                                                      §§pop();
                                                      if(_loc38_ || Boolean(param1))
                                                      {
                                                      }
                                                      §§goto(addr353);
                                                   }
                                                   §§goto(addr306);
                                                }
                                                §§goto(addr302);
                                             }
                                             break;
                                          }
                                          break loop2;
                                       }
                                       if(!_loc37_)
                                       {
                                          _loc10_++;
                                          if(_loc38_)
                                          {
                                             continue loop1;
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr752);
                                       }
                                    }
                                    while(true)
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc37_)
                                          {
                                             _loc9_[_loc10_][_loc14_] = GROUND_LOCKED;
                                             if(_loc37_ && Boolean(_loc3_))
                                             {
                                                continue loop2;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _loc9_[_loc10_][_loc14_] = _loc6_;
                                          if(_loc37_ && Boolean(_loc3_))
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§goto(addr353);
                                    }
                                    addr323:
                                    addr364:
                                 }
                                 break;
                              }
                           }
                           while(true)
                           {
                              §§push(_loc14_);
                              if(!_loc37_)
                              {
                                 §§push(§§pop() < _loc8_.x);
                                 if(!_loc37_)
                                 {
                                    §§goto(addr302);
                                 }
                                 §§goto(addr323);
                              }
                           }
                        }
                        §§goto(addr385);
                     }
                     while(true)
                     {
                        §§push(_loc14_);
                        if(_loc38_ || Boolean(_loc2_))
                        {
                           §§goto(addr323);
                           §§push(§§pop() >= _loc8_.x + _loc8_.width);
                        }
                        §§goto(addr364);
                     }
                  }
               }
               _loc31_ = §§pop();
               if(_loc38_)
               {
                  _loc32_ = _loc3_.restrictionGridSource;
                  addr720:
                  §§push(§§hasnext(_loc32_,_loc31_));
                  if(!(_loc37_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        _loc11_ = §§nextvalue(_loc31_,_loc32_);
                        if(!(_loc37_ && Boolean(_loc3_)))
                        {
                           §§push(GROUND_IRRELEVANT);
                           if(!(_loc37_ && Boolean(this)))
                           {
                              §§push(§§pop());
                              if(_loc38_ || Boolean(this))
                              {
                              }
                              addr427:
                              var _loc33_:* = §§pop();
                              var _loc34_:* = param1;
                              addr503:
                              for each(_loc5_ in _loc34_)
                              {
                                 if(_loc5_.groundType == _loc11_.groundType)
                                 {
                                    if(_loc38_ || Boolean(_loc3_))
                                    {
                                       §§push(_loc5_.whiteList);
                                       if(_loc38_ || Boolean(this))
                                       {
                                          if(§§pop())
                                          {
                                             if(!(_loc37_ && Boolean(this)))
                                             {
                                                addr501:
                                                §§push(GROUND_FREE);
                                                if(_loc38_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc37_ && Boolean(this)))
                                                   {
                                                      _loc6_ = §§pop();
                                                      if(_loc37_)
                                                      {
                                                      }
                                                   }
                                                   addr500:
                                                   §§push(§§pop());
                                                }
                                                _loc6_ = §§pop();
                                                §§goto(addr505);
                                             }
                                             addr497:
                                             §§push(GROUND_LOCKED);
                                             if(_loc38_)
                                             {
                                                §§goto(addr500);
                                             }
                                             §§goto(addr501);
                                          }
                                          §§push(_loc5_.blackList);
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc38_ || Boolean(this))
                                          {
                                             §§goto(addr497);
                                          }
                                       }
                                    }
                                    §§goto(addr501);
                                 }
                                 §§goto(addr503);
                              }
                              addr505:
                              if(_loc38_ || Boolean(_loc2_))
                              {
                                 if(!(_loc37_ && Boolean(this)))
                                 {
                                    §§push(_loc6_);
                                    if(!_loc37_)
                                    {
                                       if(§§pop() == GROUND_IRRELEVANT)
                                       {
                                          if(_loc37_)
                                          {
                                          }
                                       }
                                       §§push(0);
                                    }
                                    _loc33_ = §§pop();
                                    if(!(_loc37_ && Boolean(_loc3_)))
                                    {
                                       _loc34_ = _loc11_.configGroundRestrictionShapes;
                                       addr716:
                                       for each(_loc15_ in _loc34_)
                                       {
                                          _loc16_ = new Array();
                                          if(!(_loc37_ && Boolean(_loc3_)))
                                          {
                                             var _loc35_:int = 0;
                                             if(_loc38_)
                                             {
                                                var _loc36_:* = _loc15_.shapePoints;
                                                addr592:
                                                for each(_loc17_ in _loc36_)
                                                {
                                                   if(_loc38_ || Boolean(_loc3_))
                                                   {
                                                      _loc16_.push(_loc17_);
                                                   }
                                                   §§goto(addr592);
                                                }
                                             }
                                             if(_loc38_ || Boolean(_loc3_))
                                             {
                                                _loc16_.sortOn(["shapePosition"],Array.NUMERIC);
                                             }
                                          }
                                          _loc18_ = new Polygon(_loc16_);
                                          if(!_loc37_)
                                          {
                                             §§push(int(_loc8_.x + _loc8_.width));
                                             if(_loc38_)
                                             {
                                                _loc19_ = §§pop();
                                                if(!(_loc37_ && Boolean(param1)))
                                                {
                                                   §§push(int(_loc8_.y + _loc8_.height));
                                                   if(_loc38_)
                                                   {
                                                      _loc20_ = §§pop();
                                                      if(!_loc37_)
                                                      {
                                                         §§push(int(_loc8_.y));
                                                         if(_loc37_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      addr666:
                                                   }
                                                   addr663:
                                                   _loc22_ = §§pop();
                                                   if(!_loc37_)
                                                   {
                                                      §§goto(addr666);
                                                   }
                                                   addr713:
                                                   addr715:
                                                   addr714:
                                                   if(_loc21_ >= _loc20_)
                                                   {
                                                      §§goto(addr716);
                                                   }
                                                   §§push(int(_loc8_.x));
                                                   if(_loc38_)
                                                   {
                                                      §§goto(addr663);
                                                   }
                                                   §§push(_loc19_);
                                                   if(_loc38_)
                                                   {
                                                      if(§§pop() >= §§pop())
                                                      {
                                                         if(!(_loc37_ && Boolean(_loc3_)))
                                                         {
                                                            addr710:
                                                            _loc21_++;
                                                            if(_loc38_)
                                                            {
                                                               §§goto(addr713);
                                                            }
                                                         }
                                                         §§goto(addr716);
                                                      }
                                                      if(_loc18_.containsPoint(_loc22_,_loc21_))
                                                      {
                                                         if(!(_loc37_ && Boolean(_loc2_)))
                                                         {
                                                            _loc9_[_loc21_][_loc22_] = _loc6_;
                                                            if(_loc37_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr715);
                                                }
                                                addr696:
                                                §§push(_loc22_);
                                                if(!_loc37_)
                                                {
                                                   §§goto(addr713);
                                                }
                                                §§goto(addr714);
                                             }
                                             _loc21_ = §§pop();
                                             if(_loc38_)
                                             {
                                                §§goto(addr713);
                                             }
                                             §§goto(addr710);
                                          }
                                          _loc22_++;
                                          if(_loc38_ || Boolean(param1))
                                          {
                                             §§goto(addr696);
                                          }
                                          §§goto(addr716);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr720);
                           }
                           _loc6_ = §§pop();
                        }
                        §§goto(addr427);
                        §§push(0);
                     }
                     if(!(_loc37_ && Boolean(_loc2_)))
                     {
                        if(_loc38_ || Boolean(param1))
                        {
                           if(_loc38_ || Boolean(_loc2_))
                           {
                              §§goto(addr752);
                           }
                        }
                        §§goto(addr385);
                     }
                     §§goto(addr1087);
                  }
                  §§goto(addr1085);
               }
               §§goto(addr761);
            }
         }
         _loc13_ = new Vector.<String>();
         _loc13_.push("");
         if(_loc38_)
         {
            _loc13_.push("free");
            if(_loc37_ && Boolean(this))
            {
            }
            §§goto(addr1132);
         }
         _loc13_.push("locked");
         if(_loc38_ || Boolean(_loc3_))
         {
            this._terrain.setMatrix(_loc9_,_loc13_);
         }
         addr1132:
      }
      
      private function debugPrint(param1:Array) : void
      {
      }
      
      public function get isStartSet() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._from == null);
         if(!_loc1_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function setStart(param1:Cuboid) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  return;
               }
               addr136:
               this.updateResources();
            }
            else
            {
               §§push(this._from);
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop() == null);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        addr106:
                        if(!§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                           addr105:
                           §§push(!§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              this._from = param1;
                              if(!_loc2_)
                              {
                                 addr121:
                                 this._to = null;
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     addr91:
                     if(!§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              addr97:
                              §§push(this._from);
                           }
                           §§goto(addr121);
                        }
                        §§goto(addr105);
                     }
                     §§goto(addr106);
                  }
                  §§pop();
                  if(!_loc2_)
                  {
                     §§push(this._from);
                     if(_loc3_)
                     {
                        §§push(§§pop().x == param1.x);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(!§§pop());
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr91);
                              §§push(§§pop());
                           }
                           §§goto(addr106);
                        }
                        §§goto(addr105);
                     }
                  }
                  §§goto(addr97);
               }
               §§push(§§pop().y == param1.y);
               if(!_loc2_)
               {
                  §§goto(addr105);
               }
               §§goto(addr106);
            }
            §§goto(addr138);
         }
         if(this._configContainer)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr136);
            }
         }
         addr138:
      }
      
      public function setTo(param1:Cuboid) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!param1)
            {
               if(!_loc3_)
               {
                  this._to = param1;
                  if(_loc2_)
                  {
                     return;
                  }
                  addr88:
                  §§push(this._to.y == param1.y);
                  if(!_loc3_)
                  {
                     addr94:
                     §§push(!§§pop());
                  }
               }
            }
            else
            {
               §§push(this._to);
               if(!_loc3_)
               {
                  §§push(§§pop() == null);
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || _loc3_)
                     {
                        if(!§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§pop();
                              if(!_loc3_)
                              {
                                 §§push(this._to);
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr88);
                              }
                           }
                           §§goto(addr83);
                        }
                     }
                     addr80:
                     if(!§§pop())
                     {
                        if(_loc2_)
                        {
                           addr83:
                           §§pop();
                           if(!_loc3_)
                           {
                              §§goto(addr88);
                           }
                           §§goto(addr115);
                        }
                        §§goto(addr94);
                     }
                  }
               }
               §§push(§§pop().x == param1.x);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr80);
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr115:
               TweenMax.killDelayedCallsTo(this.updateStreet);
               if(_loc2_)
               {
                  TweenMax.delayedCall(0.1,this.updateStreet);
               }
               return;
            }
            §§goto(addr83);
         }
         this._to = param1;
         if(_loc2_)
         {
         }
         §§goto(addr83);
      }
      
      private function updateStreet() : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc4_:IntPoint = null;
         var _loc5_:* = 0;
         var _loc6_:IPlaneObject = null;
         var _loc7_:IGameObjectVo = null;
         var _loc8_:StreetObject = null;
         var _loc9_:StreetObject = null;
         var _loc10_:StreetObject = null;
         if(!(_loc14_ && Boolean(this)))
         {
            §§push(this._from == null);
            if(!(_loc14_ && _loc3_))
            {
               §§push(§§pop());
               if(!_loc14_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc14_ && _loc3_))
                     {
                        §§pop();
                        if(!(_loc14_ && _loc2_))
                        {
                           §§push(this._to == null);
                           if(_loc13_ || _loc1_)
                           {
                           }
                        }
                        addr98:
                        §§push(this._isAnimating);
                        if(_loc13_)
                        {
                        }
                        addr103:
                        if(§§pop())
                        {
                           if(_loc13_ || _loc3_)
                           {
                           }
                        }
                        this.clearTemporary();
                        var _loc1_:Vector.<IntPoint> = this._terrain.calculate2PointPath(new IntPoint(this._from.x,this._from.y),new IntPoint(this._to.x,this._to.y),"free");
                        var _loc2_:FieldBuildProxy = facade.retrieveProxy(FieldBuildProxy.NAME) as FieldBuildProxy;
                        var _loc3_:ConfigPlayfieldItemDTO = _loc2_.selectedConfig;
                        if(!_loc14_)
                        {
                           if(_loc3_ != this._configContainer)
                           {
                              if(!_loc14_)
                              {
                                 this.clearStreetPool();
                                 if(!_loc14_)
                                 {
                                    this._configContainer = _loc3_;
                                    if(_loc14_)
                                    {
                                    }
                                 }
                              }
                           }
                           addr174:
                           for each(_loc4_ in _loc1_)
                           {
                              if(!_loc14_)
                              {
                                 if(this._streetObjectPool.length <= 0)
                                 {
                                    _loc7_ = ServerTagToClassSelector.getFieldObjectVoClassByTags(this._configContainer,new Cuboid(0,0,1,1,1,1),this._timerProxy,this._gameConfigProxy,this._playfieldProxy);
                                    _loc6_ = this._factory.getPlane(_loc7_ as IPlaneObjectVo);
                                    _loc6_.presentation.visible = false;
                                    if(_loc13_ || Boolean(_loc3_))
                                    {
                                       _loc6_.container.visible = false;
                                       if(_loc13_)
                                       {
                                          _loc6_.updateIndex(_loc4_.x,_loc4_.y);
                                          if(!_loc14_)
                                          {
                                             _loc6_.moveTo(_loc4_.x * this._playfieldProxy.tileSize,_loc4_.y * this._playfieldProxy.tileSize,0);
                                             if(_loc14_)
                                             {
                                             }
                                          }
                                          facade.sendNotification(ApplicationNotificationConstants.FIELD_ADD_TEMPORARY,_loc6_);
                                          if(_loc13_ || Boolean(this))
                                          {
                                          }
                                          addr340:
                                          TweenMax.to(_loc6_.container,0.1,{"visible":true});
                                       }
                                       TweenMax.to(_loc6_.presentation,0.1,{"visible":true});
                                       if(_loc13_)
                                       {
                                          §§goto(addr340);
                                       }
                                    }
                                 }
                                 addr348:
                                 this._temporaryAdded.push(_loc6_);
                                 continue;
                              }
                              _loc6_ = this._streetObjectPool.shift();
                              _loc6_.updateIndex(_loc4_.x,_loc4_.y);
                              if(!_loc14_)
                              {
                                 _loc6_.moveTo(_loc4_.x * this._playfieldProxy.tileSize,_loc4_.y * this._playfieldProxy.tileSize,0);
                                 if(!_loc13_)
                                 {
                                    continue;
                                 }
                                 _loc6_.presentation.visible = true;
                                 if(!(_loc13_ || Boolean(_loc3_)))
                                 {
                                    continue;
                                 }
                              }
                              _loc6_.container.visible = true;
                              if(!_loc13_)
                              {
                                 continue;
                              }
                              §§goto(addr348);
                           }
                           if(_loc13_)
                           {
                              §§push(0);
                              if(_loc13_ || Boolean(this))
                              {
                                 _loc5_ = §§pop();
                                 if(_loc13_)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc5_);
                                    }
                                 }
                              }
                              while(§§pop() < this._temporaryAdded.length - 1)
                              {
                                 _loc8_ = this._temporaryAdded[_loc5_] as StreetObject;
                                 if(_loc8_ == null)
                                 {
                                    if(_loc13_)
                                    {
                                       break;
                                    }
                                    §§goto(addr570);
                                 }
                                 _loc9_ = this._temporaryAdded[_loc5_ + 1] as StreetObject;
                                 if(_loc13_ || Boolean(_loc2_))
                                 {
                                    if(_loc8_.xIndex == _loc9_.xIndex)
                                    {
                                       if(_loc13_)
                                       {
                                          if(_loc8_.yIndex < _loc9_.yIndex)
                                          {
                                             if(_loc13_)
                                             {
                                                §§push(_loc8_.streetObjectVo);
                                                if(_loc13_)
                                                {
                                                   §§push(true);
                                                   if(!(_loc14_ && Boolean(_loc1_)))
                                                   {
                                                      §§pop().n = §§pop();
                                                      if(_loc13_)
                                                      {
                                                         §§push(_loc9_.streetObjectVo);
                                                         if(_loc13_ || Boolean(_loc3_))
                                                         {
                                                            §§push(true);
                                                            if(!_loc14_)
                                                            {
                                                               §§pop().s = §§pop();
                                                               if(_loc13_ || Boolean(_loc1_))
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr469:
                                                               §§pop().n = §§pop();
                                                               if(_loc14_)
                                                               {
                                                               }
                                                            }
                                                            addr472:
                                                         }
                                                      }
                                                      §§goto(addr472);
                                                   }
                                                   else
                                                   {
                                                      addr497:
                                                      §§pop().o = §§pop();
                                                      if(_loc13_)
                                                      {
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   addr535:
                                                   §§push(true);
                                                   if(!_loc14_)
                                                   {
                                                      §§pop().w = §§pop();
                                                      if(!(_loc13_ || Boolean(_loc3_)))
                                                      {
                                                         continue;
                                                      }
                                                      §§push(_loc9_.streetObjectVo);
                                                   }
                                                }
                                                addr549:
                                                §§pop().o = §§pop();
                                                if(_loc14_)
                                                {
                                                   continue;
                                                }
                                             }
                                             addr500:
                                             §§push(_loc9_.streetObjectVo);
                                             if(_loc14_ && Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr549);
                                          }
                                          else
                                          {
                                             §§push(_loc8_.streetObjectVo);
                                             if(_loc13_)
                                             {
                                                §§push(true);
                                                if(_loc13_)
                                                {
                                                   §§pop().s = §§pop();
                                                   if(!_loc14_)
                                                   {
                                                      §§push(_loc9_.streetObjectVo);
                                                      if(_loc13_)
                                                      {
                                                         §§push(true);
                                                         if(_loc13_)
                                                         {
                                                            §§goto(addr469);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr489:
                                                         §§push(true);
                                                         if(_loc14_ && Boolean(_loc1_))
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr549);
                                                   }
                                                   §§goto(addr500);
                                                }
                                                §§goto(addr497);
                                             }
                                          }
                                          §§push(true);
                                          if(_loc13_ || Boolean(_loc2_))
                                          {
                                             §§pop().w = §§pop();
                                             if(_loc14_ && Boolean(_loc1_))
                                             {
                                                continue;
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr549);
                                          }
                                       }
                                    }
                                    else if(_loc8_.xIndex < _loc9_.xIndex)
                                    {
                                       if(_loc14_)
                                       {
                                          continue;
                                       }
                                       §§push(_loc8_.streetObjectVo);
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr489);
                                       }
                                       else
                                       {
                                          §§goto(addr535);
                                       }
                                    }
                                    else
                                    {
                                       §§push(_loc8_.streetObjectVo);
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          §§goto(addr535);
                                       }
                                    }
                                    §§goto(addr549);
                                    §§push(true);
                                 }
                                 _loc5_++;
                              }
                           }
                           §§push(0);
                           if(!_loc14_)
                           {
                              _loc5_ = §§pop();
                              if(_loc13_ || Boolean(this))
                              {
                                 addr570:
                                 loop3:
                                 while(true)
                                 {
                                    §§push(_loc5_);
                                    addr633:
                                    loop5:
                                    for(; §§pop() < this._temporaryAdded.length; continue loop3)
                                    {
                                       if(this._temporaryAdded[_loc5_] is StreetObject)
                                       {
                                          if(_loc13_ || Boolean(_loc2_))
                                          {
                                             _loc10_ = this._temporaryAdded[_loc5_] as StreetObject;
                                             if(_loc13_ || Boolean(this))
                                             {
                                                chooseTexture(_loc10_);
                                             }
                                          }
                                          break loop3;
                                       }
                                       chooseColor(this._temporaryAdded[_loc5_],_loc5_,this._resources,this._costs);
                                       if(_loc14_ && Boolean(this))
                                       {
                                          continue;
                                       }
                                       while(true)
                                       {
                                          _loc5_++;
                                          if(_loc14_)
                                          {
                                             break loop3;
                                          }
                                          continue loop5;
                                       }
                                    }
                                    break;
                                 }
                                 return;
                              }
                              §§goto(addr629);
                           }
                           §§goto(addr633);
                        }
                        this.updateResources();
                        §§goto(addr174);
                     }
                  }
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(_loc13_ || Boolean(_loc1_))
                  {
                     §§pop();
                     if(!(_loc14_ && Boolean(_loc2_)))
                     {
                        §§goto(addr98);
                     }
                  }
               }
               §§goto(addr103);
            }
            §§goto(addr98);
            §§push(§§pop());
         }
      }
      
      public function getStreetsToBuild() : Vector.<IPlaneObject>
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:IPlaneObject = null;
         var _loc1_:Vector.<IPlaneObject> = new Vector.<IPlaneObject>();
         var _loc2_:int = 0;
         while(_loc2_ < this._temporaryAdded.length)
         {
            _loc3_ = this._temporaryAdded[_loc2_];
            if(_loc5_ || Boolean(this))
            {
               if(isPlaneBuildable(_loc2_,this._resources,this._costs))
               {
                  if(_loc5_)
                  {
                  }
               }
               addr69:
               _loc2_++;
               continue;
            }
            _loc1_.push(_loc3_);
            if(!_loc5_)
            {
               continue;
            }
            §§goto(addr69);
         }
         if(!_loc4_)
         {
            this.clearTemporary();
            if(!_loc4_)
            {
               this._from = null;
            }
         }
         return _loc1_;
      }
      
      public function getNumStreetsToBuild() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._temporaryAdded != null)
            {
               if(!_loc2_)
               {
                  return this._temporaryAdded.length;
               }
            }
         }
         return 0;
      }
      
      public function clearTemporary() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:IPlaneObject = null;
         var _loc2_:StreetObject = null;
         while(this._temporaryAdded.length > 0)
         {
            _loc1_ = this._temporaryAdded.shift();
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               this._streetObjectPool.push(_loc1_);
               if(_loc4_ || Boolean(_loc1_))
               {
                  _loc1_.presentation.visible = false;
                  if(_loc4_)
                  {
                  }
                  _loc2_ = _loc1_ as StreetObject;
                  addr66:
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(_loc2_.streetObjectVo);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr150:
                        §§push(false);
                        if(_loc4_)
                        {
                           §§pop().n = §§pop();
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                           addr147:
                           §§push(_loc2_.streetObjectVo);
                        }
                        §§pop().o = §§pop();
                        continue;
                     }
                     addr149:
                     §§goto(addr150);
                     §§push(false);
                  }
                  §§push(_loc2_.streetObjectVo);
                  if(_loc4_)
                  {
                     §§push(false);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().s = §§pop();
                        if(!_loc3_)
                        {
                           §§push(_loc2_.streetObjectVo);
                           if(_loc4_ || Boolean(_loc1_))
                           {
                           }
                           §§goto(addr149);
                        }
                        §§goto(addr147);
                     }
                     addr139:
                     §§pop().w = §§pop();
                     if(!(_loc4_ || Boolean(_loc2_)))
                     {
                        continue;
                     }
                     §§goto(addr147);
                  }
                  §§push(false);
                  if(_loc4_)
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr150);
               }
               _loc1_.container.visible = false;
               if(_loc4_ || Boolean(this))
               {
               }
               §§goto(addr66);
            }
            if(!(_loc1_ is StreetObject))
            {
               continue;
            }
            §§goto(addr66);
         }
      }
      
      private function clearStreetPool() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:IPlaneObject = null;
         while(this._streetObjectPool.length > 0)
         {
            _loc1_ = this._streetObjectPool.shift();
            if(_loc2_ || _loc2_)
            {
               facade.sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,_loc1_);
            }
         }
      }
      
      public function endBuildMode() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:TweenMax = null;
         if(!_loc5_)
         {
            if(this._isAnimating)
            {
               if(!_loc5_)
               {
                  this._skipAnimation = true;
               }
            }
            §§goto(addr88);
         }
         var _loc2_:int = 0;
         for each(_loc1_ in this._delayedFloaterCalls)
         {
            if(_loc4_ || Boolean(this))
            {
               _loc1_.complete();
            }
         }
         if(_loc4_ || Boolean(_loc2_))
         {
            this._delayedFloaterCalls.length = 0;
            if(!(_loc5_ && Boolean(this)))
            {
               this._delayedBuildCalls.length = 0;
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr88);
               }
               addr88:
               this._skipAnimation = false;
               if(!_loc5_)
               {
                  this._from = null;
                  if(_loc4_)
                  {
                     addr105:
                     this._to = null;
                     if(!_loc5_)
                     {
                        this.clearTemporary();
                        if(_loc5_ && Boolean(this))
                        {
                        }
                     }
                     this.clearStreetPool();
                  }
               }
               return;
            }
         }
         §§goto(addr105);
      }
      
      private function updateResources() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._costs = 0;
            if(_loc1_)
            {
               this._resources = (facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy).ingameCurrency;
               if(_loc1_)
               {
                  §§push(this._configContainer);
                  if(!_loc2_)
                  {
                     if(§§pop().constructionPhases.length > 0)
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§push(this._configContainer);
                           if(_loc1_)
                           {
                           }
                           addr94:
                           if(Boolean(§§pop().getFirstPhaseByType(ServerPhaseTypes.CREATE_PLACE_NORMAL).getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY)))
                           {
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                        }
                        addr92:
                        §§goto(addr94);
                        §§push(this._configContainer);
                     }
                  }
                  §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                  if(!_loc2_)
                  {
                     §§push(§§pop().getFirstPhaseByType(§§pop()));
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§pop().listEntryOutputs.length > 0);
                        if(!_loc2_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_ || _loc2_)
                              {
                              }
                           }
                           §§goto(addr94);
                        }
                        §§pop();
                        if(_loc1_)
                        {
                           §§goto(addr92);
                        }
                     }
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr133);
         }
         this._costs = Math.abs(this._configContainer.getFirstPhaseByType(ServerPhaseTypes.CREATE_PLACE_NORMAL).getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY).outputAmount);
         addr133:
      }
      
      public function set isAnimating(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._isAnimating = param1;
         }
      }
      
      public function get delayedBuildCalls() : Vector.<TweenMax>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(!this._delayedBuildCalls)
            {
               if(_loc2_)
               {
                  this._delayedBuildCalls = new Vector.<TweenMax>();
               }
            }
         }
         return this._delayedBuildCalls;
      }
      
      public function get skipAnimation() : Boolean
      {
         return this._skipAnimation;
      }
      
      public function get delayedFloaterCalls() : Vector.<TweenMax>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(!this._delayedFloaterCalls)
            {
               if(_loc2_ || _loc1_)
               {
                  this._delayedFloaterCalls = new Vector.<TweenMax>();
               }
            }
         }
         return this._delayedFloaterCalls;
      }
   }
}

