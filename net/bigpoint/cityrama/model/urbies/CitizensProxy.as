package net.bigpoint.cityrama.model.urbies
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.DataLoader;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.data.XMLLoaderVars;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.model.urbies.vo.FramesetVo;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeConfigVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CitizensProxy extends Proxy implements IProxy
   {
      public static const MOOD_SAD:String = "sad";
      
      public static const MOOD_HAPPY:String = "happy";
      
      public static const MOOD_NEUTRAL:String = "neutral";
      
      public static const NAME:String = "CitizensProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         MOOD_SAD = "sad";
         if(!(_loc1_ && _loc1_))
         {
            MOOD_HAPPY = "happy";
            if(_loc2_ || _loc1_)
            {
            }
            addr60:
            NAME = "CitizensProxy";
         }
         MOOD_NEUTRAL = "neutral";
         if(!(_loc1_ && CitizensProxy))
         {
            §§goto(addr60);
         }
      }
      
      private var XML_CV_MASK:String = "xml#citizens?xml";
      
      private var _loaderQueue:LoaderMax;
      
      private var _xmlLoader:DataLoader;
      
      private var _fileRuntimeServiceProxy:FileRuntimeLoadServiceProxy;
      
      private var _globalBlanceProxy:GlobalBalanceProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _citizenBatch_sad:Vector.<UrbieLifeConfigVo>;
      
      private var _citizenBatch_happy:Vector.<UrbieLifeConfigVo>;
      
      private var _citizenBatch_normal:Vector.<UrbieLifeConfigVo>;
      
      private var _citizenBatch_event:Vector.<UrbieLifeConfigVo>;
      
      private var _citizenBatch_playfieldObjects:Vector.<UrbieLifeConfigVo>;
      
      private var _loaded:Boolean = false;
      
      private var _loading:Boolean = false;
      
      private var _carBatch:Vector.<UrbieLifeConfigVo>;
      
      private var _carEventBatch:Vector.<UrbieLifeConfigVo>;
      
      private var _carBatch_playfieldObjects:Vector.<UrbieLifeConfigVo>;
      
      private var _pfoCustomCitizenTagsFound:Dictionary;
      
      private var _pfoCustomCitizenTagsSpawned:Dictionary;
      
      private var _pfoCustomCarTagsFound:Dictionary;
      
      private var _pfoCustomCarTagsSpawned:Dictionary;
      
      public function CitizensProxy(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._loaderQueue = new LoaderMax();
            if(!_loc3_)
            {
               super(NAME,param1);
            }
         }
      }
      
      public function startLoad() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:CvTagProxy = facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
         if(_loc3_)
         {
            this._loaded = false;
            if(_loc3_ || _loc2_)
            {
               this._loading = true;
            }
         }
         §§push(_loc1_.getCvTagPath(this.XML_CV_MASK));
         if(!(_loc4_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc3_)
         {
            this._xmlLoader = new DataLoader(this.flashVarsProxy.path + _loc2_,new XMLLoaderVars().name(this.XML_CV_MASK).noCache(false));
            if(_loc4_)
            {
            }
            addr108:
            this._loaderQueue.load();
            addr109:
            return;
            addr106:
         }
         §§push(this._loaderQueue);
         if(!_loc4_)
         {
            §§pop().append(this._xmlLoader);
            if(_loc3_ || _loc2_)
            {
               this.configureListener();
               if(_loc4_ && Boolean(this))
               {
               }
               §§goto(addr109);
            }
            §§goto(addr106);
         }
         §§goto(addr108);
      }
      
      private function configureListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._loaderQueue);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(LoaderEvent.COMPLETE);
               if(_loc2_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.onComplete);
                  if(_loc1_ && _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               addr71:
               §§pop().addEventListener(§§pop(),this.onError);
               if(_loc2_)
               {
                  §§push(this._loaderQueue);
               }
               §§goto(addr83);
            }
            §§goto(addr80);
         }
         §§push(this._loaderQueue);
         if(_loc2_)
         {
            §§push(LoaderEvent.IO_ERROR);
            if(!_loc1_)
            {
               §§goto(addr71);
            }
            §§goto(addr80);
         }
         addr80:
         §§pop().addEventListener(LoaderEvent.SECURITY_ERROR,this.onError);
         addr83:
      }
      
      private function onError(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(§§findproperty(sendNotification));
            §§push(ApplicationNotificationConstants.ERROR);
            §§push("CitizensProxy:onError(");
            if(!_loc3_)
            {
               §§push(§§pop() + param1);
               if(_loc3_)
               {
               }
               addr39:
               §§pop().sendNotification(§§pop(),§§pop());
            }
            §§goto(addr39);
            §§push(§§pop() + ")");
         }
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:* = null;
         if(!(_loc7_ && Boolean(this)))
         {
            super.setData(new XML(LoaderMax.getContent(this.XML_CV_MASK)));
         }
         var _loc2_:* = "<xml><LoaderMax maxConnections=\"2\" load=\"false\">";
         var _loc4_:* = 0;
         var _loc5_:* = this.xml..texture.text();
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!(_loc7_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     if(!(_loc7_ && Boolean(_loc2_)))
                     {
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           §§push(0);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              _loc4_ = §§pop();
                              if(_loc7_)
                              {
                              }
                              addr352:
                              addr230:
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(0);
                              }
                              this._loaded = true;
                              if(_loc7_)
                              {
                              }
                              §§goto(addr360);
                           }
                           _loc4_ = §§pop();
                           if(_loc6_ || Boolean(this))
                           {
                              _loc5_ = this.xml..light.image.text();
                              if(_loc6_ || Boolean(_loc2_))
                              {
                              }
                              loop1:
                              while(true)
                              {
                                 §§push(§§hasnext(_loc5_,_loc4_));
                                 addr320:
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       break loop1;
                                    }
                                    §§push(§§nextvalue(_loc4_,_loc5_));
                                    if(!_loc7_)
                                    {
                                       _loc3_ = §§pop();
                                       if(!_loc6_)
                                       {
                                          continue;
                                       }
                                       §§push(_loc2_);
                                    }
                                    §§push(§§pop() + "<ImageLoader noCache=\"false\" name=\"");
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc3_);
                                       if(!(_loc7_ && Boolean(_loc2_)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(_loc6_ || Boolean(_loc2_))
                                          {
                                             §§push("\" url=\"");
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(_loc6_)
                                                {
                                                   §§push(this.flashVarsProxy.path);
                                                   if(_loc6_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc7_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             addr317:
                                             §§push(§§pop() + §§pop());
                                          }
                                          §§push(_loc3_);
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!_loc7_)
                                       {
                                          §§goto(addr317);
                                          §§push("\" />");
                                       }
                                    }
                                    _loc2_ = §§pop();
                                    continue loop1;
                                 }
                              }
                              addr321:
                           }
                           addr322:
                           if(!_loc7_)
                           {
                              _loc2_ += "</LoaderMax></xml>";
                              if(!_loc7_)
                              {
                                 this.fileRuntimeServiceProxy.service.addLoaderByXML(new XML(_loc2_));
                                 if(_loc6_ || Boolean(this))
                                 {
                                 }
                              }
                              addr360:
                              return;
                           }
                           §§goto(addr352);
                        }
                        this._loading = false;
                        §§goto(addr352);
                     }
                     _loc5_ = this.xml..sheet.image.text();
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        addr216:
                        while(true)
                        {
                           §§push(§§hasnext(_loc5_,_loc4_));
                           if(_loc6_)
                           {
                              break loop0;
                           }
                           break;
                        }
                        §§goto(addr320);
                        addr216:
                     }
                     while(true)
                     {
                        §§push(_loc2_);
                        addr180:
                        while(true)
                        {
                           §§push(§§pop() + "<ImageLoader noCache=\"false\" name=\"");
                           if(_loc6_)
                           {
                              addr206:
                              §§push(_loc3_);
                              if(!_loc7_)
                              {
                                 addr213:
                                 §§push(§§pop() + §§pop());
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push("\" url=\"");
                                    if(!_loc7_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc7_)
                                       {
                                       }
                                       addr215:
                                       _loc2_ = §§pop();
                                       §§goto(addr216);
                                    }
                                    addr214:
                                    §§goto(addr215);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§goto(addr214);
                                 §§push("\" />");
                              }
                              §§push(§§pop() + §§pop());
                              if(!_loc7_)
                              {
                                 addr210:
                                 §§push(§§pop() + _loc3_);
                                 if(_loc6_)
                                 {
                                 }
                                 §§goto(addr215);
                              }
                              §§goto(addr213);
                           }
                           §§push(this.flashVarsProxy.path);
                           if(!_loc7_)
                           {
                              §§goto(addr206);
                           }
                           §§goto(addr210);
                        }
                     }
                     addr179:
                  }
                  addr227:
                  if(_loc6_)
                  {
                     §§goto(addr230);
                  }
                  §§goto(addr322);
               }
               else
               {
                  §§push(§§nextvalue(_loc4_,_loc5_));
                  if(!_loc7_)
                  {
                     _loc3_ = §§pop();
                     if(!_loc6_)
                     {
                        continue;
                     }
                     §§push(_loc2_);
                  }
                  §§push(§§pop() + "<ImageLoader noCache=\"false\" name=\"");
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     §§push(_loc3_);
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc6_)
                        {
                           §§push("\" url=\"");
                           if(_loc6_)
                           {
                              addr103:
                              §§push(§§pop() + §§pop());
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 §§push(this.flashVarsProxy.path);
                                 if(_loc6_)
                                 {
                                 }
                                 addr93:
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    addr101:
                                    §§push("\" />");
                                 }
                              }
                              _loc2_ = §§pop();
                              continue;
                           }
                           §§goto(addr103);
                           §§push(§§pop() + §§pop());
                        }
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc7_)
                     {
                     }
                     §§goto(addr101);
                  }
                  §§goto(addr93);
                  §§push(_loc3_);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§goto(addr227);
               }
               §§goto(addr321);
            }
            else
            {
               §§push(§§nextvalue(_loc4_,_loc5_));
               if(_loc6_)
               {
                  _loc3_ = §§pop();
                  if(_loc6_)
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr216);
               }
               §§goto(addr180);
            }
         }
      }
      
      public function get xml() : XML
      {
         return super.data as XML;
      }
      
      public function getConfigByDependingGfxID(param1:Number) : UrbieLifeConfigVo
      {
         var gfxID:Number;
         var result:UrbieLifeConfigVo;
         var citizensGFX:XML;
         var citizen:XML;
         var textures:XMLList;
         var iteration:int;
         var texture:XML;
         var frameset:XML;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc8_ && _loc2_))
         {
            §§push(null);
            if(!_loc8_)
            {
               §§pop().§§slot[2] = §§pop();
               if(_loc9_)
               {
                  §§push(§§newactivation());
                  if(_loc9_ || Boolean(this))
                  {
                     §§push(null);
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr88:
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           §§push(§§newactivation());
                           if(_loc9_)
                           {
                              §§push(null);
                              if(_loc9_ || Boolean(this))
                              {
                              }
                              addr123:
                              §§pop().§§slot[7] = §§pop();
                              if(_loc9_ || _loc2_)
                              {
                                 addr132:
                                 §§push(§§newactivation());
                                 if(!_loc8_)
                                 {
                                    addr136:
                                    §§pop().§§slot[8] = null;
                                    if(_loc9_)
                                    {
                                    }
                                 }
                              }
                              §§push(§§newactivation());
                           }
                        }
                        §§push(§§newactivation());
                        if(!(_loc8_ && _loc2_))
                        {
                           §§push(0);
                           if(_loc9_ || Boolean(param1))
                           {
                              §§pop().§§slot[6] = §§pop();
                              if(!_loc8_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc8_ && _loc3_))
                                 {
                                    §§push(null);
                                    if(_loc9_ || _loc2_)
                                    {
                                       §§goto(addr123);
                                    }
                                    §§goto(addr136);
                                 }
                              }
                              addr147:
                              §§push(§§newactivation());
                              if(_loc9_)
                              {
                                 §§pop().§§slot[2] = new UrbieLifeConfigVo();
                                 §§goto(addr123);
                              }
                           }
                           §§pop().§§slot[3] = this.xml..requires.building.(if(!_loc8_)
                           {
                              if(@gfxID != gfxID.toString())
                              {
                                 continue loop0;
                              }
                              if(_loc8_ && _loc2_)
                              {
                                 continue loop0;
                              }
                           }, _loc3_[_loc4_] = _loc6_, false)[0];
                           if(_loc9_)
                           {
                              if(_loc9_ || Boolean(param1))
                              {
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    §§pop().§§slot[4] = §§pop().§§slot[3].parent().parent();
                                    if(!_loc8_)
                                    {
                                       if(_loc9_)
                                       {
                                       }
                                       §§goto(addr1232);
                                    }
                                    addr823:
                                    §§goto(addr1266);
                                 }
                                 §§pop().§§slot[5] = §§pop().§§slot[4].textures.texture;
                                 if(!_loc8_)
                                 {
                                    if(_loc9_ || Boolean(param1))
                                    {
                                       if(§§pop().§§slot[5].length())
                                       {
                                          if(_loc9_)
                                          {
                                             if(_loc9_)
                                             {
                                                §§pop().§§slot[6] = 1;
                                                if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                {
                                                   if(@gfxID != gfxID.toString())
                                                   {
                                                      continue loop0;
                                                   }
                                                   if(_loc8_ && _loc2_)
                                                   {
                                                      continue loop0;
                                                   }
                                                }, _loc3_[_loc4_] = _loc6_, false))
                                                {
                                                   §§push(0);
                                                   if(_loc9_ || Boolean(this))
                                                   {
                                                      var _loc3_:* = §§pop();
                                                      if(_loc9_)
                                                      {
                                                         if(!(_loc8_ && Boolean(this)))
                                                         {
                                                            var _loc4_:* = §§pop().§§slot[5];
                                                            if(_loc9_)
                                                            {
                                                               loop4:
                                                               while(true)
                                                               {
                                                                  §§push(§§hasnext(_loc4_,this.xml..requires.building.(if(!_loc8_)
                                                                  {
                                                                     if(@gfxID != gfxID.toString())
                                                                     {
                                                                        continue loop0;
                                                                     }
                                                                     if(_loc8_ && _loc2_)
                                                                     {
                                                                        continue loop0;
                                                                     }
                                                                  }, _loc3_[_loc4_] = _loc6_, false)));
                                                                  if(_loc9_)
                                                                  {
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc9_)
                                                                        {
                                                                           if(_loc9_)
                                                                           {
                                                                           }
                                                                           §§goto(addr1259);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        if(!_loc8_)
                                                                        {
                                                                           §§pop().§§slot[7] = §§nextvalue(this.xml..requires.building.(if(!_loc8_)
                                                                           {
                                                                              if(@gfxID != gfxID.toString())
                                                                              {
                                                                                 continue loop0;
                                                                              }
                                                                              if(_loc8_ && _loc2_)
                                                                              {
                                                                                 continue loop0;
                                                                              }
                                                                           }, _loc3_[_loc4_] = _loc6_, false),_loc4_);
                                                                           if(!(_loc8_ && Boolean(this)))
                                                                           {
                                                                              if(!_loc8_)
                                                                              {
                                                                                 §§pop().§§slot[2] = new UrbieLifeConfigVo();
                                                                                 if(!(_loc8_ && Boolean(this)))
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                    }
                                                                                    addr695:
                                                                                    §§push(§§pop().§§slot[2]);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§pop().fps = int(§§pop().§§slot[4].@fps.toString());
                                                                                       addr762:
                                                                                       if(!_loc8_)
                                                                                       {
                                                                                          addr707:
                                                                                          if(!(_loc8_ && Boolean(param1)))
                                                                                          {
                                                                                             addr715:
                                                                                             §§push(§§pop().§§slot[2]);
                                                                                             if(_loc9_ || _loc2_)
                                                                                             {
                                                                                                addr723:
                                                                                                §§pop().columns = int(§§pop().§§slot[4].@col.toString());
                                                                                                if(_loc8_ && Boolean(this))
                                                                                                {
                                                                                                }
                                                                                                while(_loc8_ && _loc2_)
                                                                                                {
                                                                                                }
                                                                                                addr809:
                                                                                                §§push(§§pop().§§slot[2]);
                                                                                                break;
                                                                                                addr790:
                                                                                             }
                                                                                          }
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(§§pop().§§slot[2]);
                                                                                             if(_loc9_)
                                                                                             {
                                                                                                while(true)
                                                                                                {
                                                                                                   §§pop().offset = new Point(int(§§pop().§§slot[4].@offsetX.toString()),int(§§pop().§§slot[4].@offsetY.toString()));
                                                                                                   if(!(_loc8_ && Boolean(this)))
                                                                                                   {
                                                                                                      §§goto(addr790);
                                                                                                   }
                                                                                                   break;
                                                                                                }
                                                                                                addr768:
                                                                                                §§goto(addr809);
                                                                                                addr768:
                                                                                             }
                                                                                             break loop4;
                                                                                          }
                                                                                          addr765:
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          if(!_loc8_)
                                                                                          {
                                                                                             §§goto(addr765);
                                                                                          }
                                                                                       }
                                                                                       addr762:
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       §§pop().rows = int(§§pop().§§slot[4].@row.toString());
                                                                                       if(!_loc9_)
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                       §§goto(addr762);
                                                                                    }
                                                                                    addr753:
                                                                                 }
                                                                                 addr612:
                                                                                 var _loc5_:int = 0;
                                                                                 if(_loc9_ || _loc2_)
                                                                                 {
                                                                                    var _loc6_:* = §§pop().§§slot[4].animations.frameset;
                                                                                    if(_loc8_)
                                                                                    {
                                                                                    }
                                                                                    for each(_loc5_ in _loc6_)
                                                                                    {
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          §§pop().§§slot[8] = _loc5_;
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             continue;
                                                                                          }
                                                                                       }
                                                                                       §§pop().§§slot[2].frameset[§§pop().§§slot[8].@id.toString()] = new FramesetVo(int(§§pop().§§slot[8].@start.toString()),int(§§pop().§§slot[8].@end.toString()),int(§§pop().§§slot[8].@playback.toString()));
                                                                                    }
                                                                                 }
                                                                                 if(_loc9_ || _loc2_)
                                                                                 {
                                                                                    addr687:
                                                                                    if(!(_loc8_ && Boolean(this)))
                                                                                    {
                                                                                       §§goto(addr695);
                                                                                    }
                                                                                    §§goto(addr809);
                                                                                 }
                                                                                 §§goto(addr707);
                                                                              }
                                                                              §§push(§§pop().§§slot[2]);
                                                                              if(!_loc8_)
                                                                              {
                                                                                 if(!(_loc8_ && _loc2_))
                                                                                 {
                                                                                    §§pop().id = §§pop().§§slot[4].@id.toString();
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          if(§§pop().§§slot[4].requires)
                                                                                          {
                                                                                             if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                                             {
                                                                                                if(@gfxID != gfxID.toString())
                                                                                                {
                                                                                                   continue loop0;
                                                                                                }
                                                                                                if(_loc8_ && _loc2_)
                                                                                                {
                                                                                                   continue loop0;
                                                                                                }
                                                                                             }, _loc3_[_loc4_] = _loc6_, false))
                                                                                             {
                                                                                                if(_loc9_)
                                                                                                {
                                                                                                   if(§§pop().§§slot[4].requires.building.length())
                                                                                                   {
                                                                                                      if(!(_loc8_ && Boolean(param1)))
                                                                                                      {
                                                                                                         if(!(_loc8_ && this.xml..requires.building.(if(!_loc8_)
                                                                                                         {
                                                                                                            if(@gfxID != gfxID.toString())
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                            if(_loc8_ && _loc2_)
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                         }, _loc3_[_loc4_] = _loc6_, false)))
                                                                                                         {
                                                                                                            §§push(§§pop().§§slot[2]);
                                                                                                            if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                                                            {
                                                                                                               if(@gfxID != gfxID.toString())
                                                                                                               {
                                                                                                                  continue loop0;
                                                                                                               }
                                                                                                               if(_loc8_ && _loc2_)
                                                                                                               {
                                                                                                                  continue loop0;
                                                                                                               }
                                                                                                            }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                            {
                                                                                                               if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                                                               {
                                                                                                                  if(@gfxID != gfxID.toString())
                                                                                                                  {
                                                                                                                     continue loop0;
                                                                                                                  }
                                                                                                                  if(_loc8_ && _loc2_)
                                                                                                                  {
                                                                                                                     continue loop0;
                                                                                                                  }
                                                                                                               }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                               {
                                                                                                                  §§pop().requiredBuilding = §§pop().§§slot[4].requires.building.@gfxID[0].toString();
                                                                                                                  if(_loc8_)
                                                                                                                  {
                                                                                                                  }
                                                                                                                  addr555:
                                                                                                                  if(!_loc8_)
                                                                                                                  {
                                                                                                                     §§push(§§pop().§§slot[2]);
                                                                                                                     if(!(_loc8_ && Boolean(param1)))
                                                                                                                     {
                                                                                                                        if(_loc9_ || Boolean(param1))
                                                                                                                        {
                                                                                                                           §§pop().texturePath = §§pop().§§slot[7].text().toString();
                                                                                                                           if(!_loc8_)
                                                                                                                           {
                                                                                                                              addr580:
                                                                                                                              if(_loc9_ || Boolean(param1))
                                                                                                                              {
                                                                                                                                 §§push(§§pop().§§slot[2]);
                                                                                                                                 if(_loc8_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§goto(addr768);
                                                                                                                              }
                                                                                                                              §§goto(addr715);
                                                                                                                           }
                                                                                                                           §§goto(addr687);
                                                                                                                        }
                                                                                                                        addr599:
                                                                                                                        §§push(§§pop().§§slot[6]);
                                                                                                                        if(_loc9_)
                                                                                                                        {
                                                                                                                           §§push(§§pop());
                                                                                                                           if(_loc9_)
                                                                                                                           {
                                                                                                                              §§push(§§pop() + 1);
                                                                                                                           }
                                                                                                                           §§pop().§§slot[6] = §§pop();
                                                                                                                        }
                                                                                                                        §§pop().iteration = §§pop();
                                                                                                                        if(!_loc8_)
                                                                                                                        {
                                                                                                                           §§goto(addr612);
                                                                                                                        }
                                                                                                                        §§goto(addr809);
                                                                                                                     }
                                                                                                                     break;
                                                                                                                  }
                                                                                                                  §§goto(addr809);
                                                                                                               }
                                                                                                               addr416:
                                                                                                               §§pop().animationClass = §§pop().§§slot[4].@animation.toString();
                                                                                                               if(!(_loc8_ && Boolean(param1)))
                                                                                                               {
                                                                                                                  if(_loc9_ || Boolean(this))
                                                                                                                  {
                                                                                                                     §§push(§§pop().§§slot[2]);
                                                                                                                     if(!(_loc8_ && _loc2_))
                                                                                                                     {
                                                                                                                        addr802:
                                                                                                                        if(_loc8_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                        while(true)
                                                                                                                        {
                                                                                                                           §§pop().terrain = §§pop().§§slot[4].@terrain.toString();
                                                                                                                           if(!_loc9_)
                                                                                                                           {
                                                                                                                              continue loop4;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        addr802:
                                                                                                                     }
                                                                                                                     break;
                                                                                                                  }
                                                                                                                  addr462:
                                                                                                                  §§push(§§pop().§§slot[2]);
                                                                                                                  if(!_loc8_)
                                                                                                                  {
                                                                                                                     if(!(_loc8_ && Boolean(this)))
                                                                                                                     {
                                                                                                                        §§pop().lightingData = §§pop().§§slot[4].light.data.text().toString();
                                                                                                                        if(_loc9_)
                                                                                                                        {
                                                                                                                           if(!(_loc8_ && Boolean(param1)))
                                                                                                                           {
                                                                                                                              §§push(§§pop().§§slot[2]);
                                                                                                                              if(_loc9_ || Boolean(param1))
                                                                                                                              {
                                                                                                                                 if(_loc9_ || _loc2_)
                                                                                                                                 {
                                                                                                                                    §§pop().sheetPath = §§pop().§§slot[4].sheet.image.text().toString();
                                                                                                                                    if(_loc9_ || Boolean(param1))
                                                                                                                                    {
                                                                                                                                       if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                                                                                       {
                                                                                                                                          if(@gfxID != gfxID.toString())
                                                                                                                                          {
                                                                                                                                             continue loop0;
                                                                                                                                          }
                                                                                                                                          if(_loc8_ && _loc2_)
                                                                                                                                          {
                                                                                                                                             continue loop0;
                                                                                                                                          }
                                                                                                                                       }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                                                       {
                                                                                                                                       }
                                                                                                                                       §§goto(addr809);
                                                                                                                                    }
                                                                                                                                    §§goto(addr707);
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                           while(true)
                                                                                                                           {
                                                                                                                              §§push(§§pop().§§slot[2]);
                                                                                                                              if(_loc9_ || Boolean(param1))
                                                                                                                              {
                                                                                                                                 §§goto(addr753);
                                                                                                                              }
                                                                                                                              §§goto(addr768);
                                                                                                                           }
                                                                                                                           addr745:
                                                                                                                        }
                                                                                                                        §§goto(addr580);
                                                                                                                     }
                                                                                                                     §§goto(addr802);
                                                                                                                  }
                                                                                                                  §§goto(addr723);
                                                                                                               }
                                                                                                               if(_loc9_)
                                                                                                               {
                                                                                                                  §§goto(addr462);
                                                                                                               }
                                                                                                               §§goto(addr695);
                                                                                                            }
                                                                                                            addr534:
                                                                                                            if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                                                            {
                                                                                                               if(@gfxID != gfxID.toString())
                                                                                                               {
                                                                                                                  continue loop0;
                                                                                                               }
                                                                                                               if(_loc8_ && _loc2_)
                                                                                                               {
                                                                                                                  continue loop0;
                                                                                                               }
                                                                                                            }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                            {
                                                                                                               §§pop().sheetData = §§pop().§§slot[4].sheet.data.text().toString();
                                                                                                               if(!(_loc8_ && Boolean(param1)))
                                                                                                               {
                                                                                                                  §§goto(addr555);
                                                                                                               }
                                                                                                               §§goto(addr612);
                                                                                                            }
                                                                                                            §§goto(addr599);
                                                                                                         }
                                                                                                         addr801:
                                                                                                         §§push(§§pop().§§slot[2]);
                                                                                                         if(!(_loc8_ && Boolean(param1)))
                                                                                                         {
                                                                                                            §§goto(addr534);
                                                                                                         }
                                                                                                         while(true)
                                                                                                         {
                                                                                                            §§goto(addr802);
                                                                                                         }
                                                                                                         addr801:
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                addr410:
                                                                                                §§push(§§pop().§§slot[2]);
                                                                                                if(_loc9_)
                                                                                                {
                                                                                                   if(!_loc8_)
                                                                                                   {
                                                                                                      §§goto(addr416);
                                                                                                   }
                                                                                                   §§goto(addr599);
                                                                                                }
                                                                                                §§goto(addr801);
                                                                                             }
                                                                                             §§goto(addr762);
                                                                                          }
                                                                                          if(!_loc8_)
                                                                                          {
                                                                                             §§goto(addr410);
                                                                                          }
                                                                                          §§goto(addr707);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr768);
                                                                                 }
                                                                                 §§pop().lightingPath = §§pop().§§slot[4].light.image.text().toString();
                                                                                 if(_loc9_ || Boolean(this))
                                                                                 {
                                                                                    §§goto(addr416);
                                                                                 }
                                                                                 §§goto(addr768);
                                                                              }
                                                                              if(!(_loc8_ && _loc2_))
                                                                              {
                                                                                 §§goto(addr599);
                                                                              }
                                                                              §§goto(addr802);
                                                                           }
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop().§§slot[2]);
                                                                           if(_loc9_)
                                                                           {
                                                                              §§goto(addr801);
                                                                           }
                                                                           break loop4;
                                                                        }
                                                                        addr798:
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     loop6:
                                                                     while(true)
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                                           {
                                                                              if(@gfxID != gfxID.toString())
                                                                              {
                                                                                 continue loop0;
                                                                              }
                                                                              if(_loc8_ && _loc2_)
                                                                              {
                                                                                 continue loop0;
                                                                              }
                                                                           }, _loc3_[_loc4_] = _loc6_, false))
                                                                           {
                                                                              §§pop().§§slot[8] = §§nextvalue(this.xml..requires.building.(if(!_loc8_)
                                                                              {
                                                                                 if(@gfxID != gfxID.toString())
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                                 if(_loc8_ && _loc2_)
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                              }, _loc3_[_loc4_] = _loc6_, false),_loc4_);
                                                                              addr1138:
                                                                              if(_loc9_ || _loc2_)
                                                                              {
                                                                              }
                                                                              while(true)
                                                                              {
                                                                                 continue loop6;
                                                                              }
                                                                              addr1138:
                                                                           }
                                                                           while(true)
                                                                           {
                                                                              §§pop().§§slot[2].frameset[§§pop().§§slot[8].@id.toString()] = new FramesetVo(int(§§pop().§§slot[8].@start.toString()),int(§§pop().§§slot[8].@end.toString()),int(§§pop().§§slot[8].@playback.toString()));
                                                                              §§goto(addr1138);
                                                                           }
                                                                           addr1111:
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               return §§pop();
                                                            }
                                                            while(true)
                                                            {
                                                               if(_loc9_ || _loc2_)
                                                               {
                                                                  §§goto(addr745);
                                                               }
                                                               §§goto(addr798);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr1076:
                                                            _loc4_ = §§pop().§§slot[4].animations.frameset;
                                                            if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                                                            {
                                                               if(@gfxID != gfxID.toString())
                                                               {
                                                                  continue loop0;
                                                               }
                                                               if(_loc8_ && _loc2_)
                                                               {
                                                                  continue loop0;
                                                               }
                                                            }, _loc3_[_loc4_] = _loc6_, false))
                                                            {
                                                               §§goto(addr1138);
                                                            }
                                                         }
                                                         while(true)
                                                         {
                                                            §§goto(addr1111);
                                                         }
                                                      }
                                                      if(!_loc8_)
                                                      {
                                                         §§goto(addr823);
                                                      }
                                                      else
                                                      {
                                                         addr1194:
                                                         if(_loc9_ || Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr1232);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr1067:
                                                      _loc3_ = §§pop();
                                                      if(!(_loc8_ && this.xml..requires.building.(if(!_loc8_)
                                                      {
                                                         if(@gfxID != gfxID.toString())
                                                         {
                                                            continue loop0;
                                                         }
                                                         if(_loc8_ && _loc2_)
                                                         {
                                                            continue loop0;
                                                         }
                                                      }, _loc3_[_loc4_] = _loc6_, false)))
                                                      {
                                                         §§goto(addr1076);
                                                      }
                                                   }
                                                   if(!(_loc8_ && Boolean(this)))
                                                   {
                                                      if(!_loc8_)
                                                      {
                                                         addr1152:
                                                         §§push(§§pop().§§slot[2]);
                                                         if(_loc9_ || _loc2_)
                                                         {
                                                            addr1160:
                                                            §§pop().fps = int(§§pop().§§slot[4].@fps.toString());
                                                            if(_loc9_ || _loc2_)
                                                            {
                                                               addr1174:
                                                               if(!(_loc8_ && Boolean(param1)))
                                                               {
                                                                  addr1182:
                                                                  §§push(§§pop().§§slot[2]);
                                                                  if(_loc9_)
                                                                  {
                                                                     addr1185:
                                                                     §§pop().columns = int(§§pop().§§slot[4].@col.toString());
                                                                     if(_loc8_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr1232);
                                                               }
                                                            }
                                                            §§goto(addr1194);
                                                         }
                                                         §§goto(addr1259);
                                                      }
                                                      §§goto(addr1232);
                                                   }
                                                   §§goto(addr1259);
                                                }
                                                else
                                                {
                                                   addr1031:
                                                   if(_loc8_ && Boolean(param1))
                                                   {
                                                   }
                                                }
                                             }
                                             §§goto(addr1054);
                                          }
                                          §§goto(addr1266);
                                       }
                                       else if(_loc8_)
                                       {
                                       }
                                       §§push(§§pop().§§slot[2]);
                                       if(!_loc8_)
                                       {
                                          addr1043:
                                          §§pop().texturePath = "";
                                          if(!_loc8_)
                                          {
                                             addr1046:
                                             if(!(_loc8_ && this.xml..requires.building.(if(!_loc8_)
                                             {
                                                if(@gfxID != gfxID.toString())
                                                {
                                                   continue loop0;
                                                }
                                                if(_loc8_ && _loc2_)
                                                {
                                                   continue loop0;
                                                }
                                             }, _loc3_[_loc4_] = _loc6_, false)))
                                             {
                                                addr1054:
                                                §§push(§§pop().§§slot[2]);
                                                if(!(_loc8_ && _loc2_))
                                                {
                                                   addr1062:
                                                   §§pop().iteration = 0;
                                                   if(!_loc8_)
                                                   {
                                                      addr1066:
                                                      §§goto(addr1067);
                                                      §§push(0);
                                                   }
                                                   §§goto(addr1174);
                                                }
                                                §§goto(addr1232);
                                             }
                                             §§goto(addr1182);
                                          }
                                          §§goto(addr1259);
                                       }
                                       §§goto(addr1185);
                                    }
                                    §§goto(addr1202);
                                 }
                                 addr876:
                                 if(_loc9_)
                                 {
                                    §§push(§§pop().§§slot[2]);
                                    if(!_loc8_)
                                    {
                                       if(_loc9_)
                                       {
                                          §§pop().requiredBuilding = §§pop().§§slot[4].requires.building.@gfxID[0].toString();
                                          if(_loc9_)
                                          {
                                             addr895:
                                             if(!_loc8_)
                                             {
                                                §§push(§§pop().§§slot[2]);
                                                if(_loc9_ || Boolean(this))
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§pop().id = §§pop().§§slot[4].@id.toString();
                                                      if(_loc9_)
                                                      {
                                                         if(!(_loc8_ && Boolean(param1)))
                                                         {
                                                            §§push(§§pop().§§slot[2]);
                                                            if(_loc9_)
                                                            {
                                                               if(_loc8_)
                                                               {
                                                               }
                                                            }
                                                            addr990:
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               §§pop().sheetPath = §§pop().§§slot[4].sheet.image.text().toString();
                                                               if(_loc8_ && Boolean(this))
                                                               {
                                                               }
                                                               §§goto(addr1259);
                                                            }
                                                         }
                                                         addr938:
                                                         §§push(§§pop().§§slot[2]);
                                                         if(!_loc8_)
                                                         {
                                                            §§push("");
                                                            if(!(_loc8_ && Boolean(param1)))
                                                            {
                                                               §§pop().lightingPath = §§pop();
                                                               if(!_loc8_)
                                                               {
                                                                  if(_loc9_ || _loc2_)
                                                                  {
                                                                     addr960:
                                                                     §§push(§§pop().§§slot[2]);
                                                                     if(_loc8_ && _loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr1160);
                                                                  }
                                                                  addr1202:
                                                                  §§push(§§pop().§§slot[2]);
                                                                  if(!(_loc8_ && Boolean(param1)))
                                                                  {
                                                                     addr1210:
                                                                     §§pop().rows = int(§§pop().§§slot[4].@row.toString());
                                                                     if(!(_loc8_ && this.xml..requires.building.(if(!_loc8_)
                                                                     {
                                                                        if(@gfxID != gfxID.toString())
                                                                        {
                                                                           continue loop0;
                                                                        }
                                                                        if(_loc8_ && _loc2_)
                                                                        {
                                                                           continue loop0;
                                                                        }
                                                                     }, _loc3_[_loc4_] = _loc6_, false)))
                                                                     {
                                                                        if(!(_loc8_ && _loc2_))
                                                                        {
                                                                           §§goto(addr1232);
                                                                        }
                                                                        §§goto(addr1267);
                                                                     }
                                                                     §§goto(addr1259);
                                                                  }
                                                                  addr1232:
                                                                  §§push(§§pop().§§slot[2]);
                                                                  if(_loc9_)
                                                                  {
                                                                     §§pop().offset = new Point(int(§§pop().§§slot[4].@offsetX.toString()),int(§§pop().§§slot[4].@offsetY.toString()));
                                                                     if(_loc9_)
                                                                     {
                                                                        addr1259:
                                                                        if(_loc9_)
                                                                        {
                                                                           addr1262:
                                                                           §§push(§§pop().§§slot[2]);
                                                                           if(_loc8_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr1268);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr1266:
                                                                     }
                                                                     addr1267:
                                                                     addr1268:
                                                                     return §§pop();
                                                                     return §§pop().§§slot[2];
                                                                  }
                                                               }
                                                               §§goto(addr1066);
                                                            }
                                                            §§goto(addr1043);
                                                         }
                                                      }
                                                      §§goto(addr1031);
                                                   }
                                                   addr1023:
                                                   §§pop().sheetData = §§pop().§§slot[4].sheet.data.text().toString();
                                                   if(_loc9_)
                                                   {
                                                      §§goto(addr1031);
                                                   }
                                                }
                                                §§push("");
                                                if(!(_loc8_ && _loc2_))
                                                {
                                                   §§pop().lightingData = §§pop();
                                                   if(_loc9_ || _loc2_)
                                                   {
                                                      if(!_loc8_)
                                                      {
                                                         §§push(§§pop().§§slot[2]);
                                                         if(!_loc8_)
                                                         {
                                                            §§goto(addr990);
                                                         }
                                                         §§goto(addr1259);
                                                      }
                                                      §§goto(addr1262);
                                                   }
                                                   §§goto(addr1194);
                                                }
                                                §§goto(addr1043);
                                             }
                                             §§goto(addr1182);
                                          }
                                          §§goto(addr1046);
                                       }
                                       §§pop().animationClass = §§pop().§§slot[4].@animation.toString();
                                       if(!_loc8_)
                                       {
                                          addr935:
                                          if(!_loc8_)
                                          {
                                             §§goto(addr938);
                                          }
                                          §§goto(addr960);
                                       }
                                    }
                                    §§goto(addr1062);
                                 }
                                 §§goto(addr1152);
                              }
                              if(§§pop().§§slot[4].sheet.image.text())
                              {
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    if(!_loc8_)
                                    {
                                       §§pop().§§slot[2] = new UrbieLifeConfigVo();
                                       if(!(_loc8_ && _loc2_))
                                       {
                                          if(!_loc8_)
                                          {
                                             if(§§pop().§§slot[4].requires)
                                             {
                                                if(!_loc8_)
                                                {
                                                   if(!(_loc8_ && Boolean(this)))
                                                   {
                                                      if(§§pop().§§slot[4].requires.building.length())
                                                      {
                                                         if(!_loc8_)
                                                         {
                                                            §§goto(addr876);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr938);
                                                }
                                                §§goto(addr1174);
                                             }
                                             §§goto(addr895);
                                          }
                                          §§goto(addr1262);
                                       }
                                    }
                                    §§goto(addr1267);
                                 }
                                 §§goto(addr935);
                              }
                              §§goto(addr1266);
                           }
                           if(!(_loc8_ && this.xml..requires.building.(if(!_loc8_)
                           {
                              if(@gfxID != gfxID.toString())
                              {
                                 continue loop0;
                              }
                              if(_loc8_ && _loc2_)
                              {
                                 continue loop0;
                              }
                           }, _loc3_[_loc4_] = _loc6_, false)))
                           {
                              §§push(§§pop().§§slot[2]);
                              if(_loc9_)
                              {
                                 §§goto(addr1023);
                              }
                              §§goto(addr1210);
                           }
                           §§goto(addr1054);
                           addr156:
                        }
                     }
                  }
                  addr143:
                  §§pop().§§slot[1] = param1;
                  if(!_loc8_)
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr123);
               }
               addr140:
               §§push(§§newactivation());
               if(_loc9_)
               {
                  §§goto(addr143);
               }
            }
            §§pop().§§slot[4] = §§pop();
            if(_loc9_)
            {
               §§push(§§newactivation());
               if(_loc9_)
               {
                  §§push(null);
                  if(!_loc8_)
                  {
                     §§pop().§§slot[5] = §§pop();
                     if(_loc9_ || this.xml..requires.building.(if(!_loc8_)
                     {
                        if(@gfxID != gfxID.toString())
                        {
                           continue loop0;
                        }
                        if(_loc8_ && _loc2_)
                        {
                           continue loop0;
                        }
                     }, _loc3_[_loc4_] = _loc6_, false))
                     {
                        §§goto(addr88);
                     }
                     §§goto(addr140);
                  }
                  §§goto(addr136);
               }
            }
            §§goto(addr132);
         }
         §§goto(addr156);
         §§push(0);
      }
      
      private function get happinessMood() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.globalBlanceProxy);
            if(!(_loc1_ && _loc1_))
            {
               §§push(§§pop().happinessPercental);
               if(_loc2_)
               {
                  addr68:
                  §§push(0.66);
                  if(!(_loc1_ && _loc1_))
                  {
                     addr85:
                     if(§§pop() >= §§pop())
                     {
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§push(MOOD_HAPPY);
                           if(_loc2_)
                           {
                              return §§pop();
                           }
                        }
                        §§goto(addr86);
                     }
                     else
                     {
                        §§push(this.globalBlanceProxy);
                     }
                     addr86:
                     return §§pop();
                     §§push(MOOD_NEUTRAL);
                  }
                  if(§§pop() <= §§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
                  §§goto(addr85);
               }
               addr67:
               §§goto(addr68);
               §§push(-0.66);
            }
            §§goto(addr67);
            §§push(§§pop().happinessPercental);
         }
         §§push(MOOD_SAD);
         if(_loc2_ || Boolean(this))
         {
            return §§pop();
         }
         §§goto(addr86);
      }
      
      public function get batch() : Vector.<UrbieLifeConfigVo>
      {
         return this.getBatchOfMood(this.happinessMood);
      }
      
      public function get carBatch() : Vector.<UrbieLifeConfigVo>
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:XMLList = null;
         if(!(_loc2_ && _loc2_))
         {
            if(this._carBatch)
            {
            }
            §§goto(addr59);
         }
         _loc1_ = this.xml..cars.citizen;
         if(!(_loc2_ && _loc3_))
         {
            this._carBatch = this.parseCitizenCombos(_loc1_);
         }
         addr59:
         return this._carBatch;
      }
      
      public function getSheetUrbieConfigByXMLID(param1:String) : UrbieLifeConfigVo
      {
         var id:String;
         var result:UrbieLifeConfigVo;
         var citizen:XML;
         var frameset:XML;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         §§push(§§newactivation());
         if(_loc9_)
         {
            §§push(null);
            if(_loc9_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc8_)
               {
                  addr81:
                  §§push(§§newactivation());
                  if(_loc9_ || _loc2_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[3] = this.xml..citizen.(if(_loc9_ || Boolean(param1))
                  {
                     if(@id != id)
                     {
                        continue loop0;
                     }
                     if(_loc8_ && Boolean(_loc3_))
                     {
                        continue loop0;
                     }
                  }, _loc3_[_loc4_] = _loc6_, false)[0];
                  if(_loc9_ || _loc2_)
                  {
                     if(!_loc8_)
                     {
                        if(§§pop().§§slot[3])
                        {
                           if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                           {
                              if(@id != id)
                              {
                                 continue loop0;
                              }
                              if(_loc8_ && Boolean(_loc3_))
                              {
                                 continue loop0;
                              }
                           }, _loc3_[_loc4_] = _loc6_, false))
                           {
                              if(!(_loc8_ && _loc2_))
                              {
                                 if(§§pop().§§slot[3]..texture.length())
                                 {
                                    if(_loc9_)
                                    {
                                       if(!(_loc8_ && _loc2_))
                                       {
                                          §§push(§§pop().§§slot[2]);
                                          if(!_loc8_)
                                          {
                                             if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                             {
                                                if(@id != id)
                                                {
                                                   continue loop0;
                                                }
                                                if(_loc8_ && Boolean(_loc3_))
                                                {
                                                   continue loop0;
                                                }
                                             }, _loc3_[_loc4_] = _loc6_, false))
                                             {
                                                §§pop().lightingPath = §§pop().§§slot[3].light.image.text().toString();
                                                if(_loc9_)
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§push(§§pop().§§slot[2]);
                                                      if(_loc9_)
                                                      {
                                                         if(!(_loc8_ && Boolean(param1)))
                                                         {
                                                            §§pop().lightingData = §§pop().§§slot[3].light.data.text().toString();
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               if(!_loc8_)
                                                               {
                                                                  §§push(§§pop().§§slot[2]);
                                                                  if(_loc9_)
                                                                  {
                                                                     if(_loc9_ || _loc2_)
                                                                     {
                                                                        §§pop().sheetPath = §§pop().§§slot[3].sheet.image.text().toString();
                                                                        if(_loc9_ || Boolean(param1))
                                                                        {
                                                                           if(_loc9_)
                                                                           {
                                                                              §§push(§§pop().§§slot[2]);
                                                                              if(_loc9_)
                                                                              {
                                                                                 if(_loc9_)
                                                                                 {
                                                                                 }
                                                                                 addr359:
                                                                                 §§push(§§pop().§§slot[3].@spawnEnabled == "false");
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§push(!§§pop());
                                                                                    if(_loc9_ || Boolean(param1))
                                                                                    {
                                                                                       §§pop().spawnEnabled = §§pop();
                                                                                       if(!(_loc8_ && _loc2_))
                                                                                       {
                                                                                          addr381:
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             if(§§pop().§§slot[3].@unique)
                                                                                             {
                                                                                                if(!(_loc8_ && Boolean(param1)))
                                                                                                {
                                                                                                   if(_loc9_)
                                                                                                   {
                                                                                                      §§push(§§pop().§§slot[2]);
                                                                                                      if(_loc8_)
                                                                                                      {
                                                                                                         addr525:
                                                                                                         if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                                         {
                                                                                                            if(@id != id)
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                            if(_loc8_ && Boolean(_loc3_))
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                         }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                         {
                                                                                                            §§pop().sheetData = §§pop().§§slot[3].sheet.data.text().toString();
                                                                                                            if(_loc9_ || _loc2_)
                                                                                                            {
                                                                                                            }
                                                                                                            addr755:
                                                                                                            if(_loc9_)
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr749);
                                                                                                   }
                                                                                                   addr683:
                                                                                                   §§push(§§pop().§§slot[2]);
                                                                                                   if(!(_loc8_ && _loc2_))
                                                                                                   {
                                                                                                      addr692:
                                                                                                      §§pop().unique = false;
                                                                                                      if(!_loc8_)
                                                                                                      {
                                                                                                         addr695:
                                                                                                         if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                                         {
                                                                                                            if(@id != id)
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                            if(_loc8_ && Boolean(_loc3_))
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                         }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                         {
                                                                                                            §§push(§§pop().§§slot[2]);
                                                                                                            if(_loc9_)
                                                                                                            {
                                                                                                               addr706:
                                                                                                               if(!(_loc8_ && Boolean(this)))
                                                                                                               {
                                                                                                                  addr714:
                                                                                                                  §§pop().id = §§pop().§§slot[3].@id.toString();
                                                                                                                  if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                                                  {
                                                                                                                     if(@id != id)
                                                                                                                     {
                                                                                                                        continue loop0;
                                                                                                                     }
                                                                                                                     if(_loc8_ && Boolean(_loc3_))
                                                                                                                     {
                                                                                                                        continue loop0;
                                                                                                                     }
                                                                                                                  }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                                  {
                                                                                                                     if(_loc9_ || Boolean(this))
                                                                                                                     {
                                                                                                                        addr733:
                                                                                                                        §§push(§§pop().§§slot[2]);
                                                                                                                        if(!(_loc8_ && _loc2_))
                                                                                                                        {
                                                                                                                           if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                                                           {
                                                                                                                              if(@id != id)
                                                                                                                              {
                                                                                                                                 continue loop0;
                                                                                                                              }
                                                                                                                              if(_loc8_ && Boolean(_loc3_))
                                                                                                                              {
                                                                                                                                 continue loop0;
                                                                                                                              }
                                                                                                                           }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                                           {
                                                                                                                              addr749:
                                                                                                                              §§pop().citizenID = §§pop().§§slot[3].@id.toString();
                                                                                                                              if(_loc9_)
                                                                                                                              {
                                                                                                                                 §§goto(addr755);
                                                                                                                              }
                                                                                                                              addr913:
                                                                                                                              if(_loc9_)
                                                                                                                              {
                                                                                                                              }
                                                                                                                              §§goto(addr931);
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§goto(addr984);
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§goto(addr996);
                                                                                                               }
                                                                                                               addr774:
                                                                                                               §§pop().animationClass = §§pop().§§slot[3].@animation.toString();
                                                                                                               if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                                               {
                                                                                                                  if(@id != id)
                                                                                                                  {
                                                                                                                     continue loop0;
                                                                                                                  }
                                                                                                                  if(_loc8_ && Boolean(_loc3_))
                                                                                                                  {
                                                                                                                     continue loop0;
                                                                                                                  }
                                                                                                               }, _loc3_[_loc4_] = _loc6_, false))
                                                                                                               {
                                                                                                                  addr785:
                                                                                                                  if(!(_loc8_ && Boolean(param1)))
                                                                                                                  {
                                                                                                                     §§push(§§pop().§§slot[2]);
                                                                                                                     if(_loc9_)
                                                                                                                     {
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§goto(addr981);
                                                                                                               }
                                                                                                               addr800:
                                                                                                               var _loc3_:int = 0;
                                                                                                               if(!(_loc8_ && Boolean(this)))
                                                                                                               {
                                                                                                                  var _loc4_:* = §§pop().§§slot[3].animations.frameset;
                                                                                                                  if(_loc9_ || Boolean(_loc3_))
                                                                                                                  {
                                                                                                                  }
                                                                                                                  for each(_loc3_ in _loc4_)
                                                                                                                  {
                                                                                                                     if(!(_loc8_ && Boolean(param1)))
                                                                                                                     {
                                                                                                                        §§pop().§§slot[4] = _loc3_;
                                                                                                                        if(_loc8_ && Boolean(_loc3_))
                                                                                                                        {
                                                                                                                           continue;
                                                                                                                        }
                                                                                                                     }
                                                                                                                     §§pop().§§slot[2].frameset[§§pop().§§slot[4].@id.toString()] = new FramesetVo(int(§§pop().§§slot[4].@start.toString()),int(§§pop().§§slot[4].@end.toString()),int(§§pop().§§slot[4].@playback.toString()));
                                                                                                                  }
                                                                                                               }
                                                                                                               if(_loc9_ || Boolean(param1))
                                                                                                               {
                                                                                                                  §§goto(addr883);
                                                                                                               }
                                                                                                            }
                                                                                                            §§pop().iteration = 0;
                                                                                                            if(!_loc8_)
                                                                                                            {
                                                                                                               §§goto(addr800);
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr946);
                                                                                                      }
                                                                                                      §§goto(addr913);
                                                                                                   }
                                                                                                   §§goto(addr749);
                                                                                                }
                                                                                                addr679:
                                                                                                §§goto(addr695);
                                                                                             }
                                                                                             addr430:
                                                                                             §§goto(addr695);
                                                                                          }
                                                                                       }
                                                                                       addr579:
                                                                                       if(!_loc8_)
                                                                                       {
                                                                                          §§push(§§pop().§§slot[2]);
                                                                                          if(_loc9_ || _loc2_)
                                                                                          {
                                                                                          }
                                                                                          addr671:
                                                                                          §§pop().unique = §§pop();
                                                                                          if(!(_loc8_ && Boolean(_loc3_)))
                                                                                          {
                                                                                             §§goto(addr679);
                                                                                          }
                                                                                          §§goto(addr943);
                                                                                       }
                                                                                       addr659:
                                                                                       §§push(§§pop().§§slot[2]);
                                                                                       if(_loc9_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr984);
                                                                                    }
                                                                                    addr635:
                                                                                    §§pop().spawnEnabled = §§pop();
                                                                                    if(_loc9_ || _loc2_)
                                                                                    {
                                                                                       addr643:
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          if(§§pop().§§slot[3].@unique)
                                                                                          {
                                                                                             if(!_loc8_)
                                                                                             {
                                                                                                if(_loc9_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§goto(addr659);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr943);
                                                                                          }
                                                                                          else if(!_loc8_)
                                                                                          {
                                                                                             §§goto(addr683);
                                                                                          }
                                                                                          §§goto(addr943);
                                                                                       }
                                                                                       §§goto(addr946);
                                                                                    }
                                                                                    §§goto(addr755);
                                                                                 }
                                                                                 addr612:
                                                                                 §§pop().spawnEnabled = §§pop();
                                                                                 if(_loc9_ || Boolean(param1))
                                                                                 {
                                                                                    §§goto(addr643);
                                                                                 }
                                                                                 §§goto(addr800);
                                                                              }
                                                                              if(_loc9_ || Boolean(_loc3_))
                                                                              {
                                                                              }
                                                                              §§goto(addr749);
                                                                           }
                                                                           addr272:
                                                                           §§push(§§pop().§§slot[2]);
                                                                           if(_loc9_)
                                                                           {
                                                                              if(!(_loc8_ && Boolean(this)))
                                                                              {
                                                                                 §§pop().texturePath = §§pop().§§slot[3]..texture[0].text().toString();
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    addr292:
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§push(§§pop().§§slot[2]);
                                                                                       if(_loc9_ || Boolean(param1))
                                                                                       {
                                                                                          if(_loc9_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§pop().id = §§pop().§§slot[3].@id.toString();
                                                                                             if(_loc8_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr706);
                                                                                    }
                                                                                    §§goto(addr733);
                                                                                 }
                                                                                 §§goto(addr755);
                                                                              }
                                                                              addr665:
                                                                              §§push(§§pop().§§slot[3].@unique == "true");
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§goto(addr671);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr692);
                                                                              }
                                                                           }
                                                                           §§pop().texturePath = "";
                                                                           addr557:
                                                                           if(_loc9_ || Boolean(this))
                                                                           {
                                                                              if(!_loc8_)
                                                                              {
                                                                                 addr569:
                                                                                 if(§§pop().§§slot[3].@spawnEnabled)
                                                                                 {
                                                                                    if(!(_loc8_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       §§goto(addr579);
                                                                                    }
                                                                                    addr883:
                                                                                    if(!(_loc8_ && _loc2_))
                                                                                    {
                                                                                       §§push(§§pop().§§slot[2]);
                                                                                       if(!(_loc8_ && Boolean(param1)))
                                                                                       {
                                                                                          §§pop().fps = int(§§pop().§§slot[3].@fps.toString());
                                                                                          if(_loc9_ || Boolean(this))
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr978);
                                                                                       }
                                                                                       addr919:
                                                                                       §§pop().columns = int(§§pop().§§slot[3].@col.toString());
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          if(_loc8_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr996);
                                                                                    }
                                                                                    addr931:
                                                                                    §§push(§§pop().§§slot[2]);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       addr934:
                                                                                       §§pop().rows = int(§§pop().§§slot[3].@row.toString());
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          addr943:
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             addr946:
                                                                                             §§push(§§pop().§§slot[2]);
                                                                                             if(_loc9_ || this.xml..citizen.(if(_loc9_ || Boolean(param1))
                                                                                             {
                                                                                                if(@id != id)
                                                                                                {
                                                                                                   continue loop0;
                                                                                                }
                                                                                                if(_loc8_ && Boolean(_loc3_))
                                                                                                {
                                                                                                   continue loop0;
                                                                                                }
                                                                                             }, _loc3_[_loc4_] = _loc6_, false))
                                                                                             {
                                                                                                addr954:
                                                                                                §§pop().offset = new Point(int(§§pop().§§slot[3].@offsetX.toString()),int(§§pop().§§slot[3].@offsetY.toString()));
                                                                                                if(_loc9_)
                                                                                                {
                                                                                                   addr978:
                                                                                                   if(_loc8_)
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr981:
                                                                                          §§push(§§pop().§§slot[2]);
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             addr985:
                                                                                             §§pop().terrain = §§pop().§§slot[3].@terrain.toString();
                                                                                             addr984:
                                                                                             if(_loc8_ && _loc2_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       addr996:
                                                                                    }
                                                                                    return §§pop();
                                                                                 }
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§push(§§pop().§§slot[2]);
                                                                                    if(_loc8_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr954);
                                                                                 }
                                                                                 §§goto(addr749);
                                                                              }
                                                                           }
                                                                           §§goto(addr749);
                                                                        }
                                                                        if(_loc9_)
                                                                        {
                                                                        }
                                                                        §§goto(addr579);
                                                                     }
                                                                     §§pop().sheetData = §§pop().§§slot[3].sheet.data.text().toString();
                                                                     if(_loc8_)
                                                                     {
                                                                     }
                                                                     §§goto(addr292);
                                                                  }
                                                                  addr662:
                                                                  if(_loc9_)
                                                                  {
                                                                     §§goto(addr665);
                                                                  }
                                                                  §§goto(addr749);
                                                               }
                                                               addr758:
                                                               §§push(§§pop().§§slot[2]);
                                                               if(_loc8_ && Boolean(param1))
                                                               {
                                                               }
                                                               §§goto(addr919);
                                                            }
                                                            addr509:
                                                            if(_loc8_ && Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr758);
                                                         }
                                                         §§push(§§pop().§§slot[3].@unique == "false");
                                                         if(_loc9_)
                                                         {
                                                            §§push(!§§pop());
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               §§pop().unique = §§pop();
                                                               if(!(_loc8_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr430);
                                                               }
                                                               §§goto(addr943);
                                                            }
                                                            §§goto(addr706);
                                                         }
                                                         §§goto(addr612);
                                                      }
                                                      addr627:
                                                      §§push(true);
                                                      if(!(_loc8_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr635);
                                                      }
                                                      §§goto(addr671);
                                                   }
                                                   addr549:
                                                   §§push(§§pop().§§slot[2]);
                                                   if(_loc9_ || _loc2_)
                                                   {
                                                      §§goto(addr557);
                                                   }
                                                   §§goto(addr627);
                                                }
                                                if(!_loc8_)
                                                {
                                                   §§goto(addr272);
                                                }
                                                §§goto(addr569);
                                             }
                                             §§pop().sheetPath = §§pop().§§slot[3].sheet.image.text().toString();
                                             addr489:
                                             if(!(_loc8_ && Boolean(param1)))
                                             {
                                                §§goto(addr509);
                                             }
                                             §§goto(addr749);
                                          }
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr774);
                                          }
                                          §§goto(addr985);
                                       }
                                       else
                                       {
                                          addr461:
                                          §§push(§§pop().§§slot[2]);
                                          if(_loc9_)
                                          {
                                             addr464:
                                             §§push("");
                                             if(_loc9_)
                                             {
                                                addr467:
                                                §§pop().lightingData = §§pop();
                                                if(!(_loc8_ && Boolean(_loc3_)))
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§push(§§pop().§§slot[2]);
                                                      if(_loc9_)
                                                      {
                                                         if(_loc9_ || Boolean(_loc3_))
                                                         {
                                                            §§goto(addr489);
                                                         }
                                                         §§goto(addr985);
                                                      }
                                                      §§goto(addr662);
                                                   }
                                                   §§goto(addr943);
                                                }
                                                §§goto(addr978);
                                             }
                                             §§goto(addr272);
                                          }
                                       }
                                       if(_loc9_ || Boolean(this))
                                       {
                                          addr598:
                                          §§push(§§pop().§§slot[3].@spawnEnabled == "false");
                                          if(!(_loc8_ && Boolean(param1)))
                                          {
                                             §§push(!§§pop());
                                             if(!_loc8_)
                                             {
                                                §§goto(addr612);
                                             }
                                             else
                                             {
                                                §§goto(addr635);
                                             }
                                          }
                                          §§goto(addr692);
                                       }
                                       §§goto(addr714);
                                    }
                                    else
                                    {
                                       addr453:
                                       if(_loc9_ || Boolean(this))
                                       {
                                          §§goto(addr461);
                                       }
                                    }
                                    addr916:
                                    §§push(§§pop().§§slot[2]);
                                    if(_loc9_)
                                    {
                                       §§goto(addr919);
                                    }
                                    §§goto(addr934);
                                 }
                                 else if(!_loc8_)
                                 {
                                    §§push(§§pop().§§slot[2]);
                                    if(!(_loc8_ && _loc2_))
                                    {
                                       §§push("");
                                       if(_loc9_ || Boolean(param1))
                                       {
                                          §§pop().lightingPath = §§pop();
                                          if(!_loc8_)
                                          {
                                             §§goto(addr453);
                                          }
                                          §§goto(addr643);
                                       }
                                       §§goto(addr467);
                                    }
                                    §§goto(addr692);
                                 }
                                 §§push(§§pop().§§slot[2]);
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr525);
                                 }
                                 §§goto(addr692);
                              }
                              addr325:
                              if(§§pop().§§slot[3].@spawnEnabled)
                              {
                                 if(_loc9_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr785);
                              }
                              §§goto(addr381);
                           }
                           if(_loc9_ || Boolean(this))
                           {
                              §§goto(addr325);
                           }
                           §§goto(addr916);
                        }
                        §§goto(addr999);
                     }
                     §§goto(addr749);
                     §§push(§§pop().§§slot[2]);
                  }
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop().§§slot[2]);
                     if(!(_loc8_ && Boolean(this)))
                     {
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           §§goto(addr359);
                        }
                        §§goto(addr598);
                     }
                     else
                     {
                        §§goto(addr464);
                     }
                  }
                  §§goto(addr549);
               }
               addr46:
               §§push(§§newactivation());
               if(_loc8_ && Boolean(_loc3_))
               {
               }
               §§goto(addr81);
            }
            §§pop().§§slot[4] = §§pop();
            if(!(_loc8_ && _loc2_))
            {
               §§goto(addr46);
            }
            addr80:
            §§goto(addr81);
            §§push(§§newactivation());
         }
         §§pop().§§slot[1] = param1;
         if(!(_loc8_ && Boolean(this)))
         {
            §§push(§§newactivation());
            if(_loc9_)
            {
               §§pop().§§slot[2] = new UrbieLifeConfigVo();
               if(_loc9_ || Boolean(this))
               {
               }
               §§goto(addr80);
            }
            §§goto(addr81);
         }
         if(this.xml)
         {
            §§goto(addr80);
         }
         addr999:
         return null;
      }
      
      private function checkIfBuildingConditionsAreMet(param1:String, param2:Vector.<String>) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc5_)
         {
            if(param2.indexOf(param1) == -1)
            {
               if(_loc5_ && _loc3_)
               {
               }
               §§goto(addr41);
            }
            addr41:
            return §§pop();
            §§push(_loc3_);
         }
         §§push(false);
         if(!_loc5_)
         {
            return §§pop();
         }
         §§goto(addr41);
      }
      
      private function get availableGFXids() : Vector.<String>
      {
         var _loc1_:Vector.<String> = new Vector.<String>();
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         return _loc1_;
      }
      
      public function randomUrbie(param1:int, param2:Number) : UrbieLifeConfigVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:Vector.<UrbieLifeConfigVo> = null;
         var _loc4_:int = 0;
         if(_loc5_ || Boolean(param2))
         {
            §§push(param1 == 0);
            if(!_loc6_)
            {
               §§push(!§§pop());
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(param1))
                     {
                     }
                  }
               }
               §§pop();
               if(_loc6_)
               {
               }
               addr62:
               _loc3_ = this.getEventUrbieList(param1);
               if(_loc5_ || Boolean(param1))
               {
                  if(_loc3_.length == 0)
                  {
                     if(_loc5_)
                     {
                        return this.randomPfoCitizenConfig;
                     }
                  }
               }
               _loc4_ = Math.floor(Math.random() * _loc3_.length);
               if(!(_loc6_ && Boolean(param2)))
               {
                  return _loc3_[_loc4_];
               }
               §§goto(addr112);
            }
            §§goto(addr61);
         }
         addr61:
         if(§§pop())
         {
            §§goto(addr62);
         }
         addr112:
         Math.random() < param2;
         return this.randomPfoCitizenConfig;
      }
      
      public function resetSpawnedList() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(_loc5_ || _loc3_)
         {
            §§push(!this._pfoCustomCitizenTagsSpawned);
            if(!(_loc6_ && _loc3_))
            {
               if(!§§pop())
               {
                  if(_loc6_ && _loc2_)
                  {
                  }
               }
               addr56:
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr59);
                  }
               }
            }
            §§pop();
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr56);
               §§push(!this._pfoCustomCarTagsSpawned);
            }
            addr59:
            return;
         }
         var _loc3_:int = 0;
         var _loc4_:* = this._pfoCustomCitizenTagsFound;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(!_loc6_)
            {
               if(!§§pop())
               {
                  if(_loc5_ || Boolean(this))
                  {
                     if(_loc5_)
                     {
                        if(_loc5_)
                        {
                           _loc3_ = 0;
                           if(_loc5_)
                           {
                              _loc4_ = this._pfoCustomCarTagsFound;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc4_,_loc3_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr141);
                  }
                  addr141:
                  addr142:
               }
               _loc1_ = §§nextname(_loc3_,_loc4_);
               if(_loc5_ || Boolean(this))
               {
                  this._pfoCustomCitizenTagsSpawned[_loc1_] = 0;
               }
               continue;
               return;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc2_ = §§nextname(_loc3_,_loc4_);
               if(_loc5_)
               {
                  this._pfoCustomCarTagsSpawned[_loc2_] = 0;
               }
               continue;
            }
            §§goto(addr140);
         }
      }
      
      public function scanForPfoTags() : void
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:IObject3D = null;
         var _loc7_:BillboardObject = null;
         var _loc8_:* = null;
         if(!(_loc16_ && _loc1_))
         {
            this._pfoCustomCarTagsFound = new Dictionary();
            if(_loc17_)
            {
               this._pfoCustomCarTagsSpawned = new Dictionary();
               if(_loc16_)
               {
               }
               §§goto(addr56);
            }
         }
         this._pfoCustomCitizenTagsFound = new Dictionary();
         if(_loc17_)
         {
            this._pfoCustomCitizenTagsSpawned = new Dictionary();
         }
         addr56:
         var _loc1_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc2_:int = ServerTagConstants.CLIENT_CUSTOM_URBIE.length;
         var _loc3_:int = ServerTagConstants.CLIENT_CUSTOM_CAR.length;
         for each(_loc6_ in _loc1_.objectList)
         {
            if(!(_loc6_ is BillboardObject))
            {
               continue;
            }
            _loc7_ = _loc6_ as BillboardObject;
            §§push(_loc7_.billboardObjectVo);
            if(!(_loc16_ && Boolean(_loc3_)))
            {
               §§push(§§pop());
               if(§§pop())
               {
                  §§pop();
                  if(_loc17_)
                  {
                     §§push(_loc7_.billboardObjectVo);
                     if(_loc16_ && Boolean(this))
                     {
                     }
                     addr172:
                     if(Boolean(§§pop().buildingDTO.config.tags))
                     {
                        if(!_loc16_)
                        {
                           addr177:
                           var _loc11_:int = 0;
                           if(!_loc16_)
                           {
                              var _loc12_:* = _loc7_.billboardObjectVo.buildingDTO.config.tags;
                              if(_loc17_ || Boolean(_loc3_))
                              {
                                 loop1:
                                 for each(_loc11_ in _loc12_)
                                 {
                                    §§push(_loc11_);
                                    if(!_loc16_)
                                    {
                                       §§push(§§pop());
                                       if(!_loc16_)
                                       {
                                          _loc8_ = §§pop();
                                          if(_loc16_ && Boolean(this))
                                          {
                                          }
                                          addr334:
                                          addr336:
                                          §§push(int(§§pop().indexOf(ServerTagConstants.CLIENT_CUSTOM_CAR)));
                                          if(_loc17_ || Boolean(_loc1_))
                                          {
                                             addr362:
                                             §§push(§§pop());
                                             if(_loc17_ || Boolean(_loc3_))
                                             {
                                                _loc5_ = §§pop();
                                                if(!(_loc16_ && Boolean(_loc3_)))
                                                {
                                                   addr361:
                                                   §§push(-1);
                                                }
                                             }
                                             if(§§pop() == §§pop())
                                             {
                                                continue;
                                             }
                                             if(_loc16_)
                                             {
                                                continue;
                                             }
                                             addr365:
                                             §§push(int(_loc8_.slice(_loc5_ + _loc3_,_loc8_.length)));
                                          }
                                          addr375:
                                          _loc4_ = §§pop();
                                          if(_loc17_ || Boolean(_loc1_))
                                          {
                                             if(this._pfoCustomCarTagsFound[_loc4_] != null)
                                             {
                                                var _loc13_:* = this._pfoCustomCarTagsFound;
                                                var _loc14_:*;
                                                var _loc15_:* = _loc13_[_loc14_ = _loc4_] + 1;
                                                if(_loc17_ || Boolean(this))
                                                {
                                                   _loc13_[_loc14_] = _loc15_;
                                                }
                                                addr441:
                                                continue;
                                             }
                                             if(_loc16_)
                                             {
                                             }
                                             while(true)
                                             {
                                                this._pfoCustomCarTagsSpawned[_loc4_] = 0;
                                                if(!(_loc17_ || Boolean(_loc1_)))
                                                {
                                                   continue loop1;
                                                }
                                                while(true)
                                                {
                                                   continue loop1;
                                                }
                                             }
                                             addr398:
                                          }
                                          while(true)
                                          {
                                             this._pfoCustomCarTagsFound[_loc4_] = 1;
                                             if(!_loc16_)
                                             {
                                                §§goto(addr398);
                                             }
                                             §§goto(addr410);
                                          }
                                          addr391:
                                       }
                                       addr230:
                                       §§push(int(§§pop().indexOf(§§pop())));
                                       if(!(_loc16_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop());
                                          if(_loc17_ || Boolean(_loc3_))
                                          {
                                             _loc5_ = §§pop();
                                             if(!_loc16_)
                                             {
                                                §§push(-1);
                                                if(_loc17_)
                                                {
                                                }
                                                §§goto(addr362);
                                             }
                                             §§goto(addr375);
                                          }
                                          if(§§pop() != §§pop())
                                          {
                                             if(_loc17_)
                                             {
                                                §§push(int(_loc8_.slice(_loc5_ + _loc2_,_loc8_.length)));
                                                if(!_loc17_)
                                                {
                                                   §§goto(addr361);
                                                }
                                                §§goto(addr365);
                                             }
                                             while(true)
                                             {
                                                this._pfoCustomCitizenTagsSpawned[_loc4_] = 0;
                                                if(!(_loc16_ && Boolean(this)))
                                                {
                                                   while(true)
                                                   {
                                                      continue loop1;
                                                   }
                                                   addr332:
                                                }
                                                else
                                                {
                                                   §§goto(addr391);
                                                }
                                             }
                                             addr291:
                                          }
                                          else
                                          {
                                             §§goto(addr334);
                                             §§push(_loc8_);
                                          }
                                          §§goto(addr334);
                                       }
                                       _loc4_ = §§pop();
                                       if(!(_loc16_ && Boolean(_loc3_)))
                                       {
                                          if(this._pfoCustomCitizenTagsFound[_loc4_] == null)
                                          {
                                             if(_loc17_)
                                             {
                                             }
                                             §§goto(addr410);
                                          }
                                          else
                                          {
                                             _loc13_ = this._pfoCustomCitizenTagsFound;
                                             _loc15_ = _loc13_[_loc14_ = _loc4_] + 1;
                                             if(!_loc16_)
                                             {
                                                _loc13_[_loc14_] = _loc15_;
                                             }
                                             if(_loc17_)
                                             {
                                                if(!(_loc17_ || Boolean(_loc1_)))
                                                {
                                                   §§goto(addr365);
                                                }
                                             }
                                             §§goto(addr441);
                                          }
                                       }
                                       §§goto(addr332);
                                    }
                                    §§push(ServerTagConstants.CLIENT_CUSTOM_URBIE);
                                    if(!(_loc16_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr230);
                                    }
                                    §§goto(addr336);
                                 }
                              }
                              while(true)
                              {
                                 this._pfoCustomCitizenTagsFound[_loc4_] = 1;
                                 if(_loc17_)
                                 {
                                    §§goto(addr291);
                                 }
                                 §§goto(addr398);
                              }
                           }
                        }
                     }
                  }
                  continue;
               }
               addr124:
               §§push(§§pop());
               if(!_loc16_)
               {
                  §§push(§§pop());
                  if(!_loc16_)
                  {
                     if(§§pop())
                     {
                        if(_loc17_)
                        {
                           §§pop();
                           if(!_loc16_)
                           {
                              §§push(_loc7_.billboardObjectVo);
                              if(_loc17_ || Boolean(_loc1_))
                              {
                                 §§push(§§pop().buildingDTO);
                                 if(!_loc16_)
                                 {
                                    §§push(§§pop().config);
                                    if(!_loc16_)
                                    {
                                       §§push(§§pop());
                                       if(_loc17_ || Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                              }
                              §§goto(addr172);
                           }
                           §§goto(addr177);
                        }
                        §§goto(addr172);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc16_)
                     {
                     }
                  }
                  §§goto(addr172);
               }
               §§pop();
               if(_loc17_)
               {
                  §§goto(addr172);
                  §§push(_loc7_.billboardObjectVo);
               }
               §§goto(addr177);
            }
            §§push(§§pop().buildingDTO);
            if(_loc17_)
            {
               §§goto(addr124);
               §§push(§§pop());
            }
            §§goto(addr172);
         }
      }
      
      private function get randomPfoCitizenConfig() : UrbieLifeConfigVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:* = undefined;
         var _loc2_:* = 0;
         if(_loc8_ || Boolean(this))
         {
            if(!this._pfoCustomCitizenTagsFound)
            {
               if(_loc8_ || Boolean(_loc2_))
               {
                  this.scanForPfoTags();
               }
            }
         }
         var _loc3_:int = 0;
         var _loc4_:* = this._pfoCustomCitizenTagsFound;
         while(true)
         {
            for(_loc1_ in _loc4_)
            {
               if(!_loc8_)
               {
                  break;
               }
               if(this._pfoCustomCitizenTagsSpawned[_loc1_] < this._pfoCustomCitizenTagsFound[_loc1_])
               {
                  if(_loc8_)
                  {
                     §§push(0);
                     if(_loc8_)
                     {
                        _loc2_ = §§pop();
                        if(_loc9_)
                        {
                           continue;
                        }
                        while(true)
                        {
                           §§push(_loc2_);
                        }
                     }
                     while(§§pop() < this.playfieldObjectsCitizenBatch.length)
                     {
                        if(this.playfieldObjectsCitizenBatch[_loc2_].pfoTagID != _loc1_)
                        {
                           _loc2_++;
                           if(!_loc8_)
                           {
                              break;
                           }
                           continue;
                        }
                        if(!_loc8_)
                        {
                           continue;
                        }
                     }
                     continue;
                  }
                  var _loc5_:* = this._pfoCustomCitizenTagsSpawned;
                  var _loc6_:*;
                  var _loc7_:* = _loc5_[_loc6_ = _loc1_] + 1;
                  if(!_loc9_)
                  {
                     _loc5_[_loc6_] = _loc7_;
                  }
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     break;
                  }
               }
            }
            return this.randomStandardCitizenConfig;
         }
         return this.playfieldObjectsCitizenBatch[_loc2_];
      }
      
      private function get randomPfoCarConfig() : UrbieLifeConfigVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:* = undefined;
         var _loc2_:* = 0;
         if(!(_loc9_ && Boolean(_loc2_)))
         {
            if(!this._pfoCustomCarTagsFound)
            {
               if(!(_loc9_ && _loc1_))
               {
                  this.scanForPfoTags();
               }
            }
         }
         for(_loc1_ in this._pfoCustomCarTagsFound)
         {
            if(_loc8_ || _loc1_)
            {
               if(this._pfoCustomCarTagsSpawned[_loc1_] < this._pfoCustomCarTagsFound[_loc1_])
               {
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     §§push(0);
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        _loc2_ = §§pop();
                        if(_loc9_ && Boolean(this))
                        {
                        }
                        do
                        {
                           var _loc5_:* = this._pfoCustomCarTagsSpawned;
                           var _loc6_:*;
                           var _loc7_:* = _loc5_[_loc6_ = _loc1_] + 1;
                           if(!_loc9_)
                           {
                              _loc5_[_loc6_] = _loc7_;
                           }
                           if(!(_loc9_ && _loc1_))
                           {
                              break;
                           }
                        }
                        while(_loc8_);
                        
                        return this.playfieldObjectsCarBatch[_loc2_];
                        addr107:
                     }
                     while(§§pop() < this.playfieldObjectsCarBatch.length)
                     {
                        if(this.playfieldObjectsCarBatch[_loc2_].pfoTagID != _loc1_)
                        {
                           _loc2_++;
                           if(_loc9_ && _loc1_)
                           {
                              break;
                           }
                           continue;
                        }
                        if(_loc8_)
                        {
                        }
                        §§goto(addr107);
                     }
                     addr156:
                  }
               }
               continue;
            }
            while(true)
            {
               §§goto(addr156);
            }
         }
         return this.randomStandardCarConfig;
      }
      
      private function get randomStandardCitizenConfig() : UrbieLifeConfigVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:int = Math.floor(Math.random() * this.batch.length);
         var _loc2_:UrbieLifeConfigVo = this.batch[_loc1_];
         while(true)
         {
            §§push(_loc2_.spawnEnabled);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(!§§pop());
            }
            if(!§§pop())
            {
               break;
            }
            _loc1_ = Math.floor(Math.random() * this.batch.length);
            if(!_loc3_)
            {
               break;
            }
            _loc2_ = this.batch[_loc1_];
         }
         return _loc2_;
      }
      
      public function randomCar(param1:int, param2:Number) : UrbieLifeConfigVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:Vector.<UrbieLifeConfigVo> = null;
         var _loc4_:int = 0;
         if(!_loc6_)
         {
            §§push(param1 == 0);
            if(!(_loc6_ && Boolean(param2)))
            {
               §§push(!§§pop());
               if(_loc5_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                     }
                  }
               }
               §§goto(addr61);
            }
            §§pop();
            if(_loc6_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         addr61:
         if(§§pop())
         {
            addr62:
            _loc3_ = this.getEventCarList(param1);
            if(_loc5_ || Boolean(_loc3_))
            {
               if(_loc3_.length == 0)
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     return this.randomPfoCarConfig;
                  }
               }
               §§goto(addr118);
            }
            _loc4_ = Math.floor(Math.random() * _loc3_.length);
            if(!(_loc6_ && Boolean(param1)))
            {
               addr118:
               return _loc3_[_loc4_];
            }
         }
         Math.random() < param2;
         return this.randomPfoCarConfig;
      }
      
      private function get randomStandardCarConfig() : UrbieLifeConfigVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:Vector.<UrbieLifeConfigVo> = this.carBatch;
         var _loc2_:* = int(Math.floor(Math.random() * _loc1_.length));
         var _loc3_:UrbieLifeConfigVo = _loc1_[_loc2_];
         while(true)
         {
            §§push(_loc3_.spawnEnabled);
            if(_loc5_)
            {
               §§push(!§§pop());
               if(_loc5_ || Boolean(_loc2_))
               {
                  if(!§§pop())
                  {
                     if(_loc4_ && Boolean(_loc3_))
                     {
                     }
                  }
               }
               §§pop();
               if(!_loc4_)
               {
                  while(true)
                  {
                     §§push(_loc3_.eventID);
                     addr97:
                     while(true)
                     {
                        §§push(§§pop() == 0);
                        if(_loc5_)
                        {
                           §§push(!§§pop());
                        }
                     }
                  }
                  addr95:
               }
               §§goto(addr103);
            }
            while(true)
            {
               if(!§§pop())
               {
                  addr103:
                  return _loc3_;
               }
               §§push(int(Math.floor(Math.random() * _loc1_.length)));
               if(_loc5_ || Boolean(this))
               {
                  _loc2_ = §§pop();
                  if(!_loc4_)
                  {
                     break;
                  }
                  §§goto(addr95);
               }
               §§goto(addr97);
            }
            _loc3_ = _loc1_[_loc2_];
         }
      }
      
      private function getEventUrbieList(param1:int) : Vector.<UrbieLifeConfigVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:Vector.<UrbieLifeConfigVo> = this.eventBatch;
         var _loc3_:Vector.<UrbieLifeConfigVo> = new Vector.<UrbieLifeConfigVo>();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].eventID == param1)
            {
               if(!_loc5_)
               {
                  _loc3_.push(_loc2_[_loc4_]);
                  if(!_loc6_)
                  {
                     continue;
                  }
               }
            }
            _loc4_++;
            if(_loc5_ && Boolean(this))
            {
               break;
            }
         }
         return _loc3_;
      }
      
      private function getEventCarList(param1:int) : Vector.<UrbieLifeConfigVo>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Vector.<UrbieLifeConfigVo> = this.carBatch;
         var _loc3_:Vector.<UrbieLifeConfigVo> = new Vector.<UrbieLifeConfigVo>();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_].eventID == param1)
            {
               if(_loc5_ || Boolean(param1))
               {
                  _loc3_.push(_loc2_[_loc4_]);
                  if(!(_loc5_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            _loc4_++;
            if(!_loc5_)
            {
               break;
            }
         }
         return _loc3_;
      }
      
      public function get loaded() : Boolean
      {
         return this._loaded;
      }
      
      public function get loading() : Boolean
      {
         return this._loading;
      }
      
      private function get flashVarsProxy() : FlashVarsProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._flashVarsProxy);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._flashVarsProxy;
         return §§pop();
      }
      
      private function get fileRuntimeServiceProxy() : FileRuntimeLoadServiceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._fileRuntimeServiceProxy);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr38:
               §§push(this._fileRuntimeServiceProxy);
            }
            return §§pop();
         }
         this._fileRuntimeServiceProxy = facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME) as FileRuntimeLoadServiceProxy;
         §§goto(addr38);
      }
      
      private function get globalBlanceProxy() : GlobalBalanceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._globalBlanceProxy);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr48:
               §§push(this._globalBlanceProxy);
            }
            return §§pop();
         }
         this._globalBlanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
         §§goto(addr48);
      }
      
      private function setCitizenBatchByMood(param1:String, param2:Vector.<UrbieLifeConfigVo>) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = param1;
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(MOOD_SAD);
            if(_loc4_)
            {
               §§push(_loc3_);
               if(_loc4_)
               {
                  §§goto(addr85);
               }
               §§goto(addr84);
            }
            addr84:
            if(§§pop() === §§pop())
            {
               addr85:
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr93);
               }
               else
               {
                  §§push(MOOD_HAPPY);
               }
               §§push(1);
               if(!_loc5_)
               {
                  addr88:
               }
               §§goto(addr93);
            }
            else
            {
               §§push(2);
            }
            addr93:
            switch(§§pop())
            {
               case 0:
                  this._citizenBatch_sad = param2;
                  if(_loc4_)
                  {
                  }
                  break;
               case 1:
                  this._citizenBatch_happy = param2;
                  if(_loc4_ || Boolean(param2))
                  {
                     break;
                  }
                  addr46:
                  break;
               default:
                  this._citizenBatch_normal = param2;
                  if(_loc4_)
                  {
                     §§goto(addr46);
                  }
            }
            return;
            §§push(_loc3_);
         }
         §§push(0);
         if(_loc5_ && Boolean(_loc3_))
         {
            §§goto(addr88);
         }
         §§goto(addr93);
      }
      
      private function getCitizenBatchByMood(param1:String) : Vector.<UrbieLifeConfigVo>
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(MOOD_SAD);
            if(!_loc3_)
            {
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                     addr98:
                     switch(§§pop())
                     {
                        case 0:
                           return this._citizenBatch_sad;
                        case 1:
                           return this._citizenBatch_happy;
                        default:
                           return this._citizenBatch_normal;
                     }
                  }
                  else
                  {
                     §§push(MOOD_HAPPY);
                  }
                  addr85:
                  §§push(1);
                  if(_loc4_ || Boolean(this))
                  {
                     addr93:
                  }
                  §§goto(addr98);
               }
               addr84:
               if(§§pop() === §§pop())
               {
                  §§goto(addr85);
               }
               else
               {
                  §§push(2);
               }
               §§goto(addr98);
            }
            §§goto(addr84);
            §§push(_loc2_);
         }
         §§push(0);
         if(!_loc4_)
         {
            §§goto(addr93);
         }
         §§goto(addr98);
      }
      
      public function getBatchOfMood(param1:String) : Vector.<UrbieLifeConfigVo>
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:XMLList = null;
         if(_loc5_ || Boolean(this))
         {
            if(this.getCitizenBatchByMood(param1) == null)
            {
            }
            §§goto(addr151);
         }
         var _loc3_:* = param1;
         if(_loc5_)
         {
            §§push(MOOD_SAD);
            if(_loc5_ || Boolean(this))
            {
               §§push(_loc3_);
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(MOOD_HAPPY);
                     if(_loc5_)
                     {
                        §§push(_loc3_);
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_ && Boolean(_loc2_))
                              {
                              }
                           }
                           else
                           {
                              §§push(MOOD_NEUTRAL);
                           }
                           addr135:
                           §§push(2);
                           if(_loc5_)
                           {
                              addr138:
                           }
                        }
                     }
                  }
                  §§goto(addr143);
               }
               §§goto(addr134);
            }
            addr134:
            if(§§pop() === §§pop())
            {
               §§goto(addr135);
            }
            else
            {
               §§push(3);
            }
            addr143:
            switch(§§pop())
            {
               case 0:
                  _loc2_ = this.xml..sad.citizen;
                  if(_loc5_)
                  {
                     addr145:
                     this.setCitizenBatchByMood(param1,this.parseCitizenCombos(_loc2_));
                  }
                  break;
               case 1:
                  _loc2_ = this.xml..happy.citizen;
                  §§goto(addr145);
               case 2:
                  _loc2_ = this.xml.neutral..citizen;
                  §§goto(addr145);
               default:
                  §§goto(addr145);
            }
            addr151:
            return this.getCitizenBatchByMood(param1);
            §§push(_loc3_);
         }
         §§push(1);
         if(!_loc5_)
         {
            §§goto(addr138);
         }
         §§goto(addr143);
      }
      
      public function get eventBatch() : Vector.<UrbieLifeConfigVo>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(!this._citizenBatch_event)
            {
               if(_loc1_)
               {
                  this._citizenBatch_event = this.parseCitizenCombos(this.xml..event.citizen);
               }
            }
         }
         return this._citizenBatch_event;
      }
      
      public function get playfieldObjectsCitizenBatch() : Vector.<UrbieLifeConfigVo>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this._citizenBatch_playfieldObjects)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr29);
         }
         this._citizenBatch_playfieldObjects = this.parseCitizenCombos(this.xml..playfieldObjectCitizens.citizen);
         addr29:
         return this._citizenBatch_playfieldObjects;
      }
      
      public function get playfieldObjectsCarBatch() : Vector.<UrbieLifeConfigVo>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this._carBatch_playfieldObjects)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr29);
         }
         this._carBatch_playfieldObjects = this.parseCitizenCombos(this.xml..playfieldObjectCars.citizen);
         addr29:
         return this._carBatch_playfieldObjects;
      }
      
      private function parseCitizenCombos(param1:XMLList) : Vector.<UrbieLifeConfigVo>
      {
         var _loc16_:Boolean = true;
         var _loc17_:Boolean = false;
         var _loc3_:UrbieLifeConfigVo = null;
         var _loc4_:XML = null;
         var _loc5_:Vector.<String> = null;
         var _loc6_:XMLList = null;
         var _loc7_:* = 0;
         var _loc8_:XML = null;
         var _loc9_:XML = null;
         var _loc2_:Vector.<UrbieLifeConfigVo> = new Vector.<UrbieLifeConfigVo>();
         for each(_loc4_ in param1)
         {
            _loc5_ = this.availableGFXids;
            _loc6_ = _loc4_.textures.texture;
            if(_loc6_.length())
            {
               if(_loc16_)
               {
                  §§push(1);
                  if(_loc16_)
                  {
                     _loc7_ = §§pop();
                     if(_loc16_)
                     {
                        §§push(0);
                     }
                  }
                  var _loc12_:* = §§pop();
                  if(_loc16_)
                  {
                     for each(_loc8_ in _loc6_)
                     {
                        _loc3_ = new UrbieLifeConfigVo();
                        if(_loc16_)
                        {
                           _loc3_.id = _loc4_.@id.toString();
                           if(!_loc17_)
                           {
                              if(_loc4_.requires)
                              {
                                 if(_loc16_)
                                 {
                                    if(_loc4_.requires.building.length())
                                    {
                                       if(!(_loc17_ && Boolean(_loc3_)))
                                       {
                                          _loc3_.requiredBuilding = _loc4_.requires.building.@gfxID[0].toString();
                                          if(_loc17_)
                                          {
                                          }
                                          addr334:
                                          _loc3_.eventID = int(_loc4_.@eventID.toString());
                                          if(!_loc17_)
                                          {
                                             addr343:
                                             _loc3_.pfoTagID = int(_loc4_.@pfoTagID.toString());
                                             if(_loc16_ || Boolean(this))
                                             {
                                                addr357:
                                                _loc2_.push(_loc3_);
                                             }
                                          }
                                          continue;
                                       }
                                    }
                                 }
                                 addr147:
                                 _loc3_.lightingData = _loc4_.light.data.text().toString();
                                 if(!_loc17_)
                                 {
                                    _loc3_.sheetPath = _loc4_.sheet.image.text().toString();
                                    if(!_loc17_)
                                    {
                                       _loc3_.sheetData = _loc4_.sheet.data.text().toString();
                                       if(_loc16_)
                                       {
                                          §§push(_loc3_);
                                          §§push(_loc4_.@spawnEnabled == "false");
                                          if(_loc16_)
                                          {
                                             §§push(!§§pop());
                                          }
                                          §§pop().spawnEnabled = §§pop();
                                          if(!(_loc17_ && Boolean(_loc3_)))
                                          {
                                             addr190:
                                             §§push(_loc3_);
                                             §§push(_loc4_.@unique == "false");
                                             if(_loc16_)
                                             {
                                                §§push(!§§pop());
                                             }
                                             §§pop().unique = §§pop();
                                             if(_loc16_)
                                             {
                                             }
                                             §§goto(addr357);
                                          }
                                       }
                                    }
                                    addr299:
                                    _loc3_.offset = new Point(int(_loc4_.@offsetX.toString()),int(_loc4_.@offsetY.toString()));
                                    if(!(_loc17_ && Boolean(this)))
                                    {
                                       addr320:
                                       _loc3_.terrain = _loc4_.@terrain.toString();
                                       if(_loc17_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr334);
                                    }
                                    §§goto(addr343);
                                 }
                              }
                           }
                           addr201:
                           _loc3_.texturePath = _loc8_.text().toString();
                           if(_loc16_)
                           {
                              §§push(_loc3_);
                              §§push(_loc7_);
                              if(!_loc17_)
                              {
                                 §§push(§§pop());
                                 if(!_loc17_)
                                 {
                                    §§push(§§pop() + 1);
                                 }
                                 _loc7_ = §§pop();
                              }
                              §§pop().iteration = §§pop();
                              if(!_loc17_)
                              {
                                 var _loc14_:int = 0;
                                 if(!_loc17_)
                                 {
                                    for each(_loc9_ in _loc4_.animations.frameset)
                                    {
                                       if(_loc16_)
                                       {
                                          _loc3_.frameset[_loc9_.@id.toString()] = new FramesetVo(int(_loc9_.@start.toString()),int(_loc9_.@end.toString()),int(_loc9_.@playback.toString()));
                                       }
                                    }
                                 }
                                 if(!_loc17_)
                                 {
                                    _loc3_.fps = int(_loc4_.@fps.toString());
                                    if(_loc16_)
                                    {
                                    }
                                 }
                                 §§goto(addr299);
                              }
                              _loc3_.columns = int(_loc4_.@col.toString());
                              if(_loc16_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr334);
                           }
                           _loc3_.rows = int(_loc4_.@row.toString());
                           if(_loc16_)
                           {
                              §§goto(addr299);
                           }
                           §§goto(addr320);
                        }
                        _loc3_.animationClass = _loc4_.@animation.toString();
                        if(!_loc17_)
                        {
                           _loc3_.lightingPath = _loc4_.light.image.text().toString();
                           if(_loc16_ || Boolean(_loc3_))
                           {
                              §§goto(addr147);
                           }
                           §§goto(addr201);
                        }
                        §§goto(addr190);
                     }
                  }
                  if(_loc16_ || Boolean(param1))
                  {
                  }
               }
               continue;
            }
            if(!_loc4_.sheet.image.text())
            {
               continue;
            }
            _loc3_ = new UrbieLifeConfigVo();
            if(_loc16_)
            {
               if(_loc4_.requires)
               {
                  if(!_loc17_)
                  {
                     if(_loc4_.requires.building.length())
                     {
                        if(!_loc17_)
                        {
                           _loc3_.requiredBuilding = _loc4_.requires.building.@gfxID[0].toString();
                           if(!_loc16_)
                           {
                              continue;
                           }
                        }
                        addr435:
                        _loc3_.sheetPath = _loc4_.sheet.image.text().toString();
                        if(!(_loc17_ && Boolean(param1)))
                        {
                           _loc3_.sheetData = _loc4_.sheet.data.text().toString();
                           if(_loc17_ && Boolean(_loc3_))
                           {
                           }
                           addr632:
                           _loc3_.eventID = int(_loc4_.@eventID.toString());
                           if(_loc16_ || Boolean(_loc3_))
                           {
                              addr653:
                              _loc3_.pfoTagID = int(_loc4_.@pfoTagID.toString());
                              if(_loc16_ || Boolean(param1))
                              {
                                 addr667:
                                 _loc2_.push(_loc3_);
                              }
                           }
                           continue;
                        }
                        _loc3_.texturePath = "";
                        if(_loc17_)
                        {
                        }
                        §§goto(addr653);
                     }
                  }
                  addr581:
                  _loc3_.columns = int(_loc4_.@col.toString());
                  if(!(_loc17_ && Boolean(_loc3_)))
                  {
                     addr595:
                     _loc3_.rows = int(_loc4_.@row.toString());
                     if(!(_loc17_ && Boolean(_loc2_)))
                     {
                        addr609:
                        _loc3_.offset = new Point(int(_loc4_.@offsetX.toString()),int(_loc4_.@offsetY.toString()));
                        if(_loc16_)
                        {
                        }
                        §§goto(addr667);
                     }
                     §§goto(addr653);
                  }
                  _loc3_.terrain = _loc4_.@terrain.toString();
                  if(_loc16_)
                  {
                     §§goto(addr632);
                  }
                  §§goto(addr653);
               }
               _loc3_.id = _loc4_.@id.toString();
               if(_loc16_)
               {
                  _loc3_.animationClass = _loc4_.@animation.toString();
                  if(!_loc17_)
                  {
                     _loc3_.lightingPath = "";
                     if(_loc17_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr581);
                  }
                  §§goto(addr632);
               }
               _loc3_.lightingData = "";
               if(!_loc17_)
               {
                  §§goto(addr435);
               }
               §§goto(addr581);
            }
            _loc3_.iteration = 0;
            if(_loc16_)
            {
               §§push(_loc3_);
               §§push(_loc4_.@spawnEnabled == "false");
               if(!_loc17_)
               {
                  §§push(!§§pop());
               }
               §§pop().spawnEnabled = §§pop();
               if(!(_loc17_ && Boolean(this)))
               {
                  §§push(_loc3_);
                  §§push(_loc4_.@unique == "false");
                  if(_loc16_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().unique = §§pop();
                  if(_loc16_ || Boolean(_loc3_))
                  {
                  }
                  §§goto(addr595);
               }
               §§goto(addr653);
            }
            _loc12_ = 0;
            if(!(_loc17_ && Boolean(param1)))
            {
               for each(_loc9_ in _loc4_.animations.frameset)
               {
                  if(!(_loc17_ && Boolean(_loc2_)))
                  {
                     _loc3_.frameset[_loc9_.@id.toString()] = new FramesetVo(int(_loc9_.@start.toString()),int(_loc9_.@end.toString()),int(_loc9_.@playback.toString()));
                  }
               }
            }
            if(!(_loc16_ || Boolean(_loc3_)))
            {
               continue;
            }
            _loc3_.fps = int(_loc4_.@fps.toString());
            if(_loc16_ || Boolean(this))
            {
               §§goto(addr581);
            }
            §§goto(addr609);
         }
         return _loc2_;
      }
   }
}

