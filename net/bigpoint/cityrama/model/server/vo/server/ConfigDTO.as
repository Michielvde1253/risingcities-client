package net.bigpoint.cityrama.model.server.vo.server
{
   import flash.utils.Dictionary;
   import mx.logging.LogEventLevel;
   import net.bigpoint.cityrama.model.events.vo.ServerEventTypeConst;
   import net.bigpoint.cityrama.model.server.ConfigProfessionalTraitDTO;
   import net.bigpoint.cityrama.model.server.MapEntryDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.ConfigQuestDTO;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   
   public class ConfigDTO
   {
      private var _playfields:Dictionary;
      
      private var _playfieldlayers:Dictionary;
      
      private var _playfieldtypes:Dictionary;
      
      private var _levels:Dictionary;
      
      private var _items:Dictionary;
      
      private var _assists:Dictionary;
      
      private var _resources:Dictionary;
      
      private var _goods:Dictionary;
      
      private var _quests:Dictionary;
      
      private var _resourceIds:Dictionary;
      
      private var _resourceStrings:Dictionary;
      
      private var _boosterpacks:Dictionary;
      
      private var _improvementBoosterPacks:Dictionary;
      
      private var _paymentPacks:Dictionary;
      
      private var _tags:Dictionary;
      
      private var _playfieldsExpansions:Dictionary;
      
      private var _permissions:Dictionary;
      
      private var _restrictions:Dictionary;
      
      private var _inventories:Dictionary;
      
      private var _professionalSpecializations:Dictionary;
      
      private var _professionalAttributes:Dictionary;
      
      private var _configProfessionalLevel:Dictionary;
      
      private var _balanceParameters:Dictionary;
      
      private var _version:Number;
      
      private var _runningEvents:Vector.<ConfigEventDTO>;
      
      private var _professionalTraits:Dictionary;
      
      private var _improvements:Dictionary;
      
      private var _cityImprovements:Dictionary;
      
      private var _upcomingEvents:Vector.<ConfigUpcomingEventDTO>;
      
      private var _features:Dictionary;
      
      private var _configCityWheelDTO:ConfigCityWheelDTO;
      
      private var _masteryBoni:Dictionary;
      
      private var _configCinema:ConfigCinemaDTO;
      
      private var _flashConfig:Dictionary;
      
      public function ConfigDTO(param1:Object)
      {
         var _loc57_:Boolean = true;
         var _loc58_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Object = null;
         var _loc11_:Object = null;
         var _loc12_:Object = null;
         var _loc13_:Object = null;
         var _loc14_:Object = null;
         var _loc15_:Object = null;
         var _loc16_:Object = null;
         var _loc17_:Object = null;
         var _loc18_:Object = null;
         var _loc19_:Object = null;
         var _loc20_:Object = null;
         var _loc21_:Object = null;
         var _loc22_:Object = null;
         var _loc23_:Object = null;
         var _loc24_:Object = null;
         var _loc25_:Object = null;
         var _loc26_:Object = null;
         var _loc27_:Object = null;
         var _loc28_:Object = null;
         var _loc29_:Object = null;
         var _loc30_:ConfigPlayfieldDTO = null;
         var _loc31_:ConfigPlayfieldExpansionDTO = null;
         var _loc32_:ConfigPlayfieldLayerDTO = null;
         var _loc33_:ConfigPlayfieldTypeDTO = null;
         var _loc34_:ConfigUserLevelDTO = null;
         var _loc35_:ConfigPlayfieldItemDTO = null;
         var _loc36_:ConfigAssistDTO = null;
         var _loc37_:ConfigResourceDTO = null;
         var _loc38_:ConfigTagDTO = null;
         var _loc39_:ConfigGoodDTO = null;
         var _loc40_:ConfigQuestDTO = null;
         var _loc41_:ConfigPaymentPackDTO = null;
         var _loc42_:ConfigPlayfieldItemPermissionDTO = null;
         var _loc43_:ConfigGroundRestrictionDTO = null;
         var _loc44_:ConfigProfessionalSpecializationDTO = null;
         var _loc45_:ConfigProfessionalAttributeDTO = null;
         var _loc46_:ConfigProfessionalLevelDTO = null;
         var _loc47_:ConfigBoosterDTO = null;
         var _loc48_:ConfigBoosterDTO = null;
         var _loc49_:ConfigBalanceDTO = null;
         var _loc50_:ConfigImprovementDTO = null;
         var _loc51_:ConfigImprovementDTO = null;
         var _loc52_:ConfigMasteryBonusDTO = null;
         var _loc53_:Object = null;
         var _loc54_:MapEntryDTO = null;
         if(!(_loc58_ && Boolean(param1)))
         {
            super();
            if(!(_loc58_ && Boolean(_loc2_)))
            {
               this._playfields = new Dictionary();
            }
         }
         var _loc55_:* = 0;
         var _loc56_:* = param1.p;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc56_,_loc55_));
            if(_loc57_)
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc55_,_loc56_);
                  _loc30_ = new ConfigPlayfieldDTO(_loc2_);
                  if(_loc57_)
                  {
                     this._playfields[_loc30_.id] = _loc30_;
                  }
                  continue;
               }
               if(_loc57_)
               {
                  if(_loc57_ || Boolean(_loc2_))
                  {
                     if(_loc57_ || Boolean(this))
                     {
                        this._playfieldsExpansions = new Dictionary();
                        if(_loc57_ || Boolean(_loc3_))
                        {
                           §§push(0);
                           if(_loc57_ || Boolean(_loc3_))
                           {
                              _loc55_ = §§pop();
                              if(_loc57_ || Boolean(param1))
                              {
                                 _loc56_ = param1.pe;
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc56_,_loc55_));
                                    if(_loc57_)
                                    {
                                       if(§§pop())
                                       {
                                          _loc3_ = §§nextvalue(_loc55_,_loc56_);
                                          _loc31_ = new ConfigPlayfieldExpansionDTO(_loc3_);
                                          _loc31_.log(LogEventLevel.WARN,1);
                                          if(!(_loc58_ && Boolean(_loc3_)))
                                          {
                                             this._playfieldsExpansions[_loc31_.id] = _loc31_;
                                          }
                                          continue;
                                       }
                                       if(_loc57_)
                                       {
                                          if(_loc57_)
                                          {
                                             if(_loc57_)
                                             {
                                                this._playfieldlayers = new Dictionary();
                                                if(!_loc58_)
                                                {
                                                   §§push(0);
                                                   if(!_loc58_)
                                                   {
                                                      _loc55_ = §§pop();
                                                      if(_loc57_ || Boolean(param1))
                                                      {
                                                         _loc56_ = param1.pl;
                                                         loop2:
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc56_,_loc55_));
                                                            if(!_loc58_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  _loc4_ = §§nextvalue(_loc55_,_loc56_);
                                                                  _loc32_ = new ConfigPlayfieldLayerDTO(_loc4_);
                                                                  if(_loc57_ || Boolean(_loc3_))
                                                                  {
                                                                     this._playfieldlayers[_loc32_.id] = _loc32_;
                                                                  }
                                                                  continue;
                                                               }
                                                               if(!(_loc58_ && Boolean(_loc2_)))
                                                               {
                                                                  if(!_loc58_)
                                                                  {
                                                                     if(!(_loc58_ && Boolean(this)))
                                                                     {
                                                                        this._playfieldtypes = new Dictionary();
                                                                        if(!(_loc58_ && Boolean(_loc2_)))
                                                                        {
                                                                           §§push(0);
                                                                           if(!_loc58_)
                                                                           {
                                                                              _loc55_ = §§pop();
                                                                              if(_loc57_ || Boolean(param1))
                                                                              {
                                                                                 _loc56_ = param1.pt;
                                                                                 loop3:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§hasnext(_loc56_,_loc55_));
                                                                                    if(_loc57_)
                                                                                    {
                                                                                       if(§§pop())
                                                                                       {
                                                                                          _loc5_ = §§nextvalue(_loc55_,_loc56_);
                                                                                          _loc33_ = new ConfigPlayfieldTypeDTO(_loc5_);
                                                                                          if(_loc57_ || Boolean(_loc2_))
                                                                                          {
                                                                                             this._playfieldtypes[_loc33_.id] = _loc33_;
                                                                                          }
                                                                                          continue;
                                                                                       }
                                                                                       if(!(_loc58_ && Boolean(param1)))
                                                                                       {
                                                                                          if(_loc57_)
                                                                                          {
                                                                                             if(!_loc58_)
                                                                                             {
                                                                                                this._levels = new Dictionary();
                                                                                                if(!_loc58_)
                                                                                                {
                                                                                                   §§push(0);
                                                                                                   if(_loc57_)
                                                                                                   {
                                                                                                      _loc55_ = §§pop();
                                                                                                      if(_loc58_)
                                                                                                      {
                                                                                                      }
                                                                                                      addr1368:
                                                                                                      _loc56_ = param1.prl;
                                                                                                      addr1536:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                         if(!_loc58_)
                                                                                                         {
                                                                                                            if(§§pop())
                                                                                                            {
                                                                                                               _loc19_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                               _loc46_ = new ConfigProfessionalLevelDTO(_loc19_);
                                                                                                               if(!(_loc58_ && Boolean(this)))
                                                                                                               {
                                                                                                                  this._configProfessionalLevel[_loc46_.id] = _loc46_;
                                                                                                               }
                                                                                                               continue;
                                                                                                            }
                                                                                                            if(_loc57_ || Boolean(_loc3_))
                                                                                                            {
                                                                                                               addr1408:
                                                                                                               if(_loc58_)
                                                                                                               {
                                                                                                               }
                                                                                                               addr1577:
                                                                                                               _loc56_ = param1.bal;
                                                                                                               loop5:
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                  if(_loc57_ || Boolean(_loc2_))
                                                                                                                  {
                                                                                                                     addr1614:
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        if(§§pop())
                                                                                                                        {
                                                                                                                           _loc22_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                           _loc49_ = new ConfigBalanceDTO(_loc22_);
                                                                                                                           if(!(_loc58_ && Boolean(this)))
                                                                                                                           {
                                                                                                                              this._balanceParameters[_loc49_.key] = _loc49_;
                                                                                                                           }
                                                                                                                           continue loop5;
                                                                                                                        }
                                                                                                                        if(_loc57_)
                                                                                                                        {
                                                                                                                           addr1617:
                                                                                                                           if(_loc57_)
                                                                                                                           {
                                                                                                                              addr1620:
                                                                                                                              if(_loc57_ || Boolean(_loc2_))
                                                                                                                              {
                                                                                                                                 addr1628:
                                                                                                                                 this._runningEvents = new Vector.<ConfigEventDTO>(0);
                                                                                                                                 if(_loc57_ || Boolean(_loc3_))
                                                                                                                                 {
                                                                                                                                    addr2160:
                                                                                                                                    addr1643:
                                                                                                                                    §§push(0);
                                                                                                                                    if(_loc57_)
                                                                                                                                    {
                                                                                                                                       addr1646:
                                                                                                                                       _loc55_ = §§pop();
                                                                                                                                       if(!(_loc58_ && Boolean(param1)))
                                                                                                                                       {
                                                                                                                                          addr1654:
                                                                                                                                          _loc56_ = param1.re;
                                                                                                                                          loop11:
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                             if(_loc57_ || Boolean(this))
                                                                                                                                             {
                                                                                                                                                addr1695:
                                                                                                                                                while(true)
                                                                                                                                                {
                                                                                                                                                   if(§§pop())
                                                                                                                                                   {
                                                                                                                                                      _loc23_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                      if(_loc23_.y == ServerEventTypeConst.SALE)
                                                                                                                                                      {
                                                                                                                                                         if(!_loc58_)
                                                                                                                                                         {
                                                                                                                                                            this._runningEvents.push(new ConfigEventSaleDTO(_loc23_));
                                                                                                                                                            if(!_loc57_)
                                                                                                                                                            {
                                                                                                                                                               continue loop11;
                                                                                                                                                            }
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      else
                                                                                                                                                      {
                                                                                                                                                         this._runningEvents.push(new ConfigEventDTO(_loc23_));
                                                                                                                                                      }
                                                                                                                                                      continue loop11;
                                                                                                                                                   }
                                                                                                                                                   if(_loc58_)
                                                                                                                                                   {
                                                                                                                                                   }
                                                                                                                                                }
                                                                                                                                                addr1695:
                                                                                                                                             }
                                                                                                                                             break loop3;
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                       addr1965:
                                                                                                                                       if(_loc57_)
                                                                                                                                       {
                                                                                                                                       }
                                                                                                                                       addr2159:
                                                                                                                                       §§push(0);
                                                                                                                                    }
                                                                                                                                    _loc55_ = §§pop();
                                                                                                                                    if(_loc57_)
                                                                                                                                    {
                                                                                                                                       addr2163:
                                                                                                                                       _loc56_ = param1.cf;
                                                                                                                                       loop7:
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                          addr2195:
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             if(!§§pop())
                                                                                                                                             {
                                                                                                                                                break loop7;
                                                                                                                                             }
                                                                                                                                             _loc53_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                             _loc54_ = new MapEntryDTO(_loc53_);
                                                                                                                                             if(_loc57_)
                                                                                                                                             {
                                                                                                                                                this._flashConfig[_loc54_.key] = _loc54_;
                                                                                                                                             }
                                                                                                                                             continue loop7;
                                                                                                                                          }
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    addr2198:
                                                                                                                                    return;
                                                                                                                                    addr2197:
                                                                                                                                 }
                                                                                                                                 addr2130:
                                                                                                                                 if(param1.c)
                                                                                                                                 {
                                                                                                                                    if(!_loc58_)
                                                                                                                                    {
                                                                                                                                       addr2135:
                                                                                                                                       this._configCinema = new ConfigCinemaDTO(param1.c);
                                                                                                                                       if(_loc57_ || Boolean(_loc2_))
                                                                                                                                       {
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§goto(addr2198);
                                                                                                                                 }
                                                                                                                                 addr2148:
                                                                                                                                 this._flashConfig = new Dictionary();
                                                                                                                                 if(_loc58_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§goto(addr2159);
                                                                                                                              }
                                                                                                                           }
                                                                                                                           if(_loc57_)
                                                                                                                           {
                                                                                                                              addr1776:
                                                                                                                              this._professionalTraits = new Dictionary();
                                                                                                                              if(_loc57_)
                                                                                                                              {
                                                                                                                                 addr1782:
                                                                                                                                 §§push(0);
                                                                                                                                 if(!_loc58_)
                                                                                                                                 {
                                                                                                                                    addr1785:
                                                                                                                                    _loc55_ = §§pop();
                                                                                                                                    if(!_loc58_)
                                                                                                                                    {
                                                                                                                                       addr1788:
                                                                                                                                       _loc56_ = param1.prt;
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                          if(!_loc58_)
                                                                                                                                          {
                                                                                                                                             if(§§pop())
                                                                                                                                             {
                                                                                                                                                _loc25_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                if(!(_loc58_ && Boolean(param1)))
                                                                                                                                                {
                                                                                                                                                   this._professionalTraits[_loc25_.cpt] = new ConfigProfessionalTraitDTO(_loc25_);
                                                                                                                                                }
                                                                                                                                                continue;
                                                                                                                                             }
                                                                                                                                             if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                                             {
                                                                                                                                                addr1825:
                                                                                                                                                if(_loc57_ || Boolean(this))
                                                                                                                                                {
                                                                                                                                                   addr1833:
                                                                                                                                                   if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                                                   {
                                                                                                                                                      this._improvements = new Dictionary();
                                                                                                                                                      if(!_loc58_)
                                                                                                                                                      {
                                                                                                                                                         addr1847:
                                                                                                                                                         §§push(0);
                                                                                                                                                         if(!(_loc58_ && Boolean(_loc2_)))
                                                                                                                                                         {
                                                                                                                                                            addr1855:
                                                                                                                                                            _loc55_ = §§pop();
                                                                                                                                                            if(_loc57_)
                                                                                                                                                            {
                                                                                                                                                               _loc56_ = param1.imp;
                                                                                                                                                               while(true)
                                                                                                                                                               {
                                                                                                                                                                  §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                                  if(!_loc58_)
                                                                                                                                                                  {
                                                                                                                                                                     break loop3;
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr2195);
                                                                                                                                                               }
                                                                                                                                                               addr1887:
                                                                                                                                                            }
                                                                                                                                                            addr1927:
                                                                                                                                                            _loc56_ = param1.db;
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                               §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                               if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                                                               {
                                                                                                                                                                  break loop1;
                                                                                                                                                               }
                                                                                                                                                               addr2116:
                                                                                                                                                               loop10:
                                                                                                                                                               while(true)
                                                                                                                                                               {
                                                                                                                                                                  if(!§§pop())
                                                                                                                                                                  {
                                                                                                                                                                     if(_loc57_)
                                                                                                                                                                     {
                                                                                                                                                                        addr2119:
                                                                                                                                                                        if(_loc58_ && Boolean(param1))
                                                                                                                                                                        {
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr2163);
                                                                                                                                                                     }
                                                                                                                                                                  }
                                                                                                                                                                  else
                                                                                                                                                                  {
                                                                                                                                                                     _loc29_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                                     _loc52_ = new ConfigMasteryBonusDTO(_loc29_);
                                                                                                                                                                     if(_loc57_ || Boolean(this))
                                                                                                                                                                     {
                                                                                                                                                                        this._masteryBoni[_loc52_.id] = _loc52_;
                                                                                                                                                                     }
                                                                                                                                                                     while(true)
                                                                                                                                                                     {
                                                                                                                                                                        §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                                        if(!_loc57_)
                                                                                                                                                                        {
                                                                                                                                                                           break;
                                                                                                                                                                        }
                                                                                                                                                                        continue loop10;
                                                                                                                                                                     }
                                                                                                                                                                     addr2113:
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr2195);
                                                                                                                                                               }
                                                                                                                                                            }
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      addr2068:
                                                                                                                                                      §§push(0);
                                                                                                                                                      if(_loc57_ || Boolean(this))
                                                                                                                                                      {
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr2160);
                                                                                                                                                   }
                                                                                                                                                   this._features = new Dictionary();
                                                                                                                                                   if(_loc57_ || Boolean(_loc2_))
                                                                                                                                                   {
                                                                                                                                                      addr1990:
                                                                                                                                                      §§push(0);
                                                                                                                                                      if(!(_loc58_ && Boolean(param1)))
                                                                                                                                                      {
                                                                                                                                                         addr1998:
                                                                                                                                                         _loc55_ = §§pop();
                                                                                                                                                         if(!_loc58_)
                                                                                                                                                         {
                                                                                                                                                            addr2001:
                                                                                                                                                            _loc56_ = param1.ft;
                                                                                                                                                            while(true)
                                                                                                                                                            {
                                                                                                                                                               §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                               if(!_loc58_)
                                                                                                                                                               {
                                                                                                                                                                  break loop0;
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr2116);
                                                                                                                                                            }
                                                                                                                                                            addr2027:
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr2160);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr2148);
                                                                                                                                                }
                                                                                                                                                §§goto(addr2197);
                                                                                                                                             }
                                                                                                                                             §§goto(addr2163);
                                                                                                                                          }
                                                                                                                                          break loop0;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 _loc55_ = §§pop();
                                                                                                                                 if(!(_loc58_ && Boolean(this)))
                                                                                                                                 {
                                                                                                                                    addr2084:
                                                                                                                                    _loc56_ = param1.mb;
                                                                                                                                    §§goto(addr2113);
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                           §§goto(addr2160);
                                                                                                                        }
                                                                                                                        if(_loc57_)
                                                                                                                        {
                                                                                                                           if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                           {
                                                                                                                              addr1709:
                                                                                                                              this._upcomingEvents = new Vector.<ConfigUpcomingEventDTO>(0);
                                                                                                                              if(!_loc58_)
                                                                                                                              {
                                                                                                                                 §§push(0);
                                                                                                                                 if(!(_loc58_ && Boolean(_loc2_)))
                                                                                                                                 {
                                                                                                                                    _loc55_ = §§pop();
                                                                                                                                    if(_loc57_ || Boolean(this))
                                                                                                                                    {
                                                                                                                                       addr1735:
                                                                                                                                       _loc56_ = param1.ue;
                                                                                                                                       while(true)
                                                                                                                                       {
                                                                                                                                          §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                          if(!_loc58_)
                                                                                                                                          {
                                                                                                                                             if(§§pop())
                                                                                                                                             {
                                                                                                                                                _loc24_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                if(_loc57_ || Boolean(_loc3_))
                                                                                                                                                {
                                                                                                                                                   this._upcomingEvents.push(new ConfigUpcomingEventDTO(_loc24_));
                                                                                                                                                }
                                                                                                                                                continue;
                                                                                                                                             }
                                                                                                                                             if(_loc57_)
                                                                                                                                             {
                                                                                                                                             }
                                                                                                                                             if(_loc57_)
                                                                                                                                             {
                                                                                                                                             }
                                                                                                                                          }
                                                                                                                                          §§goto(addr2116);
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    §§goto(addr2160);
                                                                                                                                 }
                                                                                                                                 §§goto(addr1785);
                                                                                                                              }
                                                                                                                              addr1904:
                                                                                                                              this._version = param1.v;
                                                                                                                              if(!(_loc58_ && Boolean(param1)))
                                                                                                                              {
                                                                                                                                 this._cityImprovements = new Dictionary();
                                                                                                                                 if(_loc57_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 addr2044:
                                                                                                                                 this._configCityWheelDTO = new ConfigCityWheelDTO(param1.w);
                                                                                                                                 if(_loc57_ || Boolean(param1))
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§goto(addr2135);
                                                                                                                              }
                                                                                                                              §§push(0);
                                                                                                                              if(!_loc58_)
                                                                                                                              {
                                                                                                                                 addr1924:
                                                                                                                                 _loc55_ = §§pop();
                                                                                                                                 if(_loc57_)
                                                                                                                                 {
                                                                                                                                    §§goto(addr1927);
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              §§goto(addr1998);
                                                                                                                           }
                                                                                                                        }
                                                                                                                     }
                                                                                                                     addr1614:
                                                                                                                  }
                                                                                                                  break loop1;
                                                                                                               }
                                                                                                            }
                                                                                                            if(_loc57_)
                                                                                                            {
                                                                                                               if(_loc57_ || Boolean(param1))
                                                                                                               {
                                                                                                                  this._improvementBoosterPacks = new Dictionary();
                                                                                                                  if(!(_loc58_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     addr1498:
                                                                                                                     §§push(0);
                                                                                                                     if(!(_loc58_ && Boolean(this)))
                                                                                                                     {
                                                                                                                        addr1506:
                                                                                                                        _loc55_ = §§pop();
                                                                                                                        if(_loc58_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                     }
                                                                                                                     §§goto(addr1855);
                                                                                                                  }
                                                                                                                  §§goto(addr2044);
                                                                                                               }
                                                                                                               §§goto(addr1990);
                                                                                                            }
                                                                                                            §§goto(addr1855);
                                                                                                         }
                                                                                                         break;
                                                                                                      }
                                                                                                      loop19:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         if(!§§pop())
                                                                                                         {
                                                                                                            if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                            {
                                                                                                               addr1544:
                                                                                                               if(_loc57_)
                                                                                                               {
                                                                                                                  if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                  {
                                                                                                                     this._balanceParameters = new Dictionary();
                                                                                                                     if(!(_loc58_ && Boolean(param1)))
                                                                                                                     {
                                                                                                                        §§push(0);
                                                                                                                        if(_loc57_ || Boolean(param1))
                                                                                                                        {
                                                                                                                           addr1574:
                                                                                                                           _loc55_ = §§pop();
                                                                                                                           if(_loc57_)
                                                                                                                           {
                                                                                                                              §§goto(addr1577);
                                                                                                                           }
                                                                                                                           §§goto(addr1855);
                                                                                                                        }
                                                                                                                        §§goto(addr1924);
                                                                                                                     }
                                                                                                                     §§goto(addr1643);
                                                                                                                  }
                                                                                                                  §§goto(addr2135);
                                                                                                               }
                                                                                                               §§goto(addr1788);
                                                                                                            }
                                                                                                            §§goto(addr1825);
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            _loc21_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                            _loc48_ = new ConfigBoosterDTO(_loc21_);
                                                                                                            if(_loc57_)
                                                                                                            {
                                                                                                               this._improvementBoosterPacks[_loc48_.id] = _loc48_;
                                                                                                            }
                                                                                                            while(true)
                                                                                                            {
                                                                                                               §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                               if(_loc57_)
                                                                                                               {
                                                                                                                  continue loop19;
                                                                                                               }
                                                                                                            }
                                                                                                            addr1533:
                                                                                                         }
                                                                                                         §§goto(addr2195);
                                                                                                      }
                                                                                                      addr1536:
                                                                                                   }
                                                                                                   addr584:
                                                                                                   _loc55_ = §§pop();
                                                                                                   if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                   {
                                                                                                      _loc56_ = param1.a;
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                         if(_loc57_ || Boolean(_loc2_))
                                                                                                         {
                                                                                                            if(§§pop())
                                                                                                            {
                                                                                                               _loc8_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                               _loc36_ = new ConfigAssistDTO(_loc8_);
                                                                                                               if(!(_loc58_ && Boolean(param1)))
                                                                                                               {
                                                                                                                  this._assists[_loc36_.id] = _loc36_;
                                                                                                               }
                                                                                                               continue;
                                                                                                            }
                                                                                                            if(_loc57_)
                                                                                                            {
                                                                                                               if(_loc57_ || Boolean(this))
                                                                                                               {
                                                                                                                  if(_loc57_)
                                                                                                                  {
                                                                                                                     this._resources = new Dictionary();
                                                                                                                     if(!_loc58_)
                                                                                                                     {
                                                                                                                        this._resourceIds = new Dictionary();
                                                                                                                        if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                        {
                                                                                                                           this._resourceStrings = new Dictionary();
                                                                                                                           if(!(_loc58_ && Boolean(this)))
                                                                                                                           {
                                                                                                                              §§push(0);
                                                                                                                              if(!_loc58_)
                                                                                                                              {
                                                                                                                                 _loc55_ = §§pop();
                                                                                                                                 if(_loc57_)
                                                                                                                                 {
                                                                                                                                    _loc56_ = param1.r;
                                                                                                                                    loop21:
                                                                                                                                    while(true)
                                                                                                                                    {
                                                                                                                                       §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                       if(!_loc58_)
                                                                                                                                       {
                                                                                                                                          while(true)
                                                                                                                                          {
                                                                                                                                             if(§§pop())
                                                                                                                                             {
                                                                                                                                                _loc9_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                _loc37_ = new ConfigResourceDTO(_loc9_);
                                                                                                                                                if(!(_loc58_ && Boolean(this)))
                                                                                                                                                {
                                                                                                                                                   this._resources[_loc37_.id] = _loc37_;
                                                                                                                                                   if(!_loc58_)
                                                                                                                                                   {
                                                                                                                                                      this._resourceIds[_loc37_.type] = _loc37_.id;
                                                                                                                                                      if(!_loc57_)
                                                                                                                                                      {
                                                                                                                                                         continue loop21;
                                                                                                                                                      }
                                                                                                                                                   }
                                                                                                                                                   this._resourceStrings[_loc37_.id] = _loc37_.type;
                                                                                                                                                }
                                                                                                                                                continue loop21;
                                                                                                                                             }
                                                                                                                                             if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                                             {
                                                                                                                                                if(_loc57_)
                                                                                                                                                {
                                                                                                                                                   if(_loc57_)
                                                                                                                                                   {
                                                                                                                                                      this._tags = new Dictionary();
                                                                                                                                                      if(!_loc58_)
                                                                                                                                                      {
                                                                                                                                                         §§push(0);
                                                                                                                                                         if(_loc57_)
                                                                                                                                                         {
                                                                                                                                                            _loc55_ = §§pop();
                                                                                                                                                            if(!(_loc58_ && Boolean(this)))
                                                                                                                                                            {
                                                                                                                                                               _loc56_ = param1.t;
                                                                                                                                                               while(true)
                                                                                                                                                               {
                                                                                                                                                                  §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                                  if(!_loc58_)
                                                                                                                                                                  {
                                                                                                                                                                     if(§§pop())
                                                                                                                                                                     {
                                                                                                                                                                        _loc10_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                                        _loc38_ = new ConfigTagDTO(_loc10_);
                                                                                                                                                                        if(_loc57_ || Boolean(_loc2_))
                                                                                                                                                                        {
                                                                                                                                                                           this._tags[_loc38_.tagId] = _loc38_;
                                                                                                                                                                        }
                                                                                                                                                                        continue;
                                                                                                                                                                     }
                                                                                                                                                                     if(!_loc58_)
                                                                                                                                                                     {
                                                                                                                                                                        if(_loc57_ || Boolean(_loc2_))
                                                                                                                                                                        {
                                                                                                                                                                           if(!_loc58_)
                                                                                                                                                                           {
                                                                                                                                                                              this._goods = new Dictionary();
                                                                                                                                                                              if(_loc57_)
                                                                                                                                                                              {
                                                                                                                                                                                 §§push(0);
                                                                                                                                                                                 if(_loc58_ && Boolean(param1))
                                                                                                                                                                                 {
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr1924);
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr1498);
                                                                                                                                                                           }
                                                                                                                                                                           §§goto(addr2130);
                                                                                                                                                                        }
                                                                                                                                                                        addr908:
                                                                                                                                                                        _loc56_ = param1.q;
                                                                                                                                                                        while(true)
                                                                                                                                                                        {
                                                                                                                                                                           §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                                                           if(_loc57_ || Boolean(_loc3_))
                                                                                                                                                                           {
                                                                                                                                                                              if(§§pop())
                                                                                                                                                                              {
                                                                                                                                                                                 _loc12_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                                                                                 _loc40_ = new ConfigQuestDTO(_loc12_);
                                                                                                                                                                                 if(!_loc58_)
                                                                                                                                                                                 {
                                                                                                                                                                                    this._quests[_loc40_.id] = _loc40_;
                                                                                                                                                                                 }
                                                                                                                                                                                 continue;
                                                                                                                                                                              }
                                                                                                                                                                              if(!(_loc58_ && Boolean(param1)))
                                                                                                                                                                              {
                                                                                                                                                                                 addr948:
                                                                                                                                                                                 if(!(_loc58_ && Boolean(_loc2_)))
                                                                                                                                                                                 {
                                                                                                                                                                                    if(_loc57_)
                                                                                                                                                                                    {
                                                                                                                                                                                    }
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr1620);
                                                                                                                                                                              }
                                                                                                                                                                              if(_loc58_)
                                                                                                                                                                              {
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr1577);
                                                                                                                                                                           }
                                                                                                                                                                           break loop0;
                                                                                                                                                                        }
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr1408);
                                                                                                                                                                  }
                                                                                                                                                                  break;
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr1695);
                                                                                                                                                            }
                                                                                                                                                            §§goto(addr2084);
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr1506);
                                                                                                                                                      }
                                                                                                                                                   }
                                                                                                                                                }
                                                                                                                                                §§goto(addr2163);
                                                                                                                                             }
                                                                                                                                             §§goto(addr1617);
                                                                                                                                          }
                                                                                                                                          addr727:
                                                                                                                                       }
                                                                                                                                       break loop0;
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 addr1142:
                                                                                                                                 if(_loc57_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§push(0);
                                                                                                                                 if(!_loc58_)
                                                                                                                                 {
                                                                                                                                    _loc55_ = §§pop();
                                                                                                                                    if(_loc58_ && Boolean(param1))
                                                                                                                                    {
                                                                                                                                    }
                                                                                                                                    §§goto(addr1833);
                                                                                                                                 }
                                                                                                                                 §§goto(addr1574);
                                                                                                                              }
                                                                                                                              _loc55_ = §§pop();
                                                                                                                              if(!(_loc58_ && Boolean(_loc3_)))
                                                                                                                              {
                                                                                                                                 addr826:
                                                                                                                                 _loc56_ = param1.go;
                                                                                                                                 while(true)
                                                                                                                                 {
                                                                                                                                    §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                                    if(!(_loc58_ && Boolean(param1)))
                                                                                                                                    {
                                                                                                                                       break loop2;
                                                                                                                                    }
                                                                                                                                    §§goto(addr1695);
                                                                                                                                 }
                                                                                                                                 addr854:
                                                                                                                              }
                                                                                                                              §§goto(addr1617);
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§goto(addr1628);
                                                                                                                     }
                                                                                                                  }
                                                                                                                  addr1075:
                                                                                                                  this._restrictions = new Dictionary();
                                                                                                                  if(_loc57_ || Boolean(param1))
                                                                                                                  {
                                                                                                                  }
                                                                                                                  §§goto(addr1628);
                                                                                                               }
                                                                                                               _loc56_ = param1.bs;
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                                  if(_loc57_ || Boolean(_loc3_))
                                                                                                                  {
                                                                                                                     if(§§pop())
                                                                                                                     {
                                                                                                                        _loc20_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                                        _loc47_ = new ConfigBoosterDTO(_loc20_);
                                                                                                                        if(!(_loc58_ && Boolean(_loc2_)))
                                                                                                                        {
                                                                                                                           this._boosterpacks[_loc47_.id] = _loc47_;
                                                                                                                        }
                                                                                                                        continue;
                                                                                                                     }
                                                                                                                     if(!_loc58_)
                                                                                                                     {
                                                                                                                        §§goto(addr1476);
                                                                                                                     }
                                                                                                                     §§goto(addr2163);
                                                                                                                  }
                                                                                                                  break loop3;
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr1698);
                                                                                                         }
                                                                                                         §§goto(addr1536);
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                addr1145:
                                                                                                this._inventories = new Dictionary();
                                                                                                if(_loc58_ && Boolean(_loc2_))
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr1776);
                                                                                             }
                                                                                             addr1018:
                                                                                             §§push(0);
                                                                                             if(_loc57_)
                                                                                             {
                                                                                                _loc55_ = §§pop();
                                                                                                if(_loc57_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   _loc56_ = param1.pr;
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§hasnext(_loc56_,_loc55_));
                                                                                                      if(!(_loc58_ && Boolean(param1)))
                                                                                                      {
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            _loc14_ = §§nextvalue(_loc55_,_loc56_);
                                                                                                            _loc42_ = new ConfigPlayfieldItemPermissionDTO(_loc14_);
                                                                                                            if(!_loc58_)
                                                                                                            {
                                                                                                               this._permissions[_loc42_.id] = _loc42_;
                                                                                                            }
                                                                                                            continue;
                                                                                                         }
                                                                                                         if(_loc57_ || Boolean(_loc3_))
                                                                                                         {
                                                                                                            if(_loc58_)
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1408);
                                                                                                      }
                                                                                                      break loop3;
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr2036:
                                                                                          if(_loc57_ || Boolean(param1))
                                                                                          {
                                                                                             §§goto(addr2044);
                                                                                          }
                                                                                          §§goto(addr2135);
                                                                                       }
                                                                                       if(!_loc58_)
                                                                                       {
                                                                                          addr1901:
                                                                                          if(!_loc58_)
                                                                                          {
                                                                                             §§goto(addr1904);
                                                                                          }
                                                                                          §§goto(addr1990);
                                                                                       }
                                                                                       §§goto(addr2001);
                                                                                    }
                                                                                    break;
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       if(!(_loc58_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr1898);
                                                                                       }
                                                                                       §§goto(addr2163);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       _loc26_ = §§nextvalue(_loc55_,_loc56_);
                                                                                       _loc50_ = new ConfigImprovementDTO(_loc26_);
                                                                                       if(!(_loc58_ && Boolean(param1)))
                                                                                       {
                                                                                          this._improvements[_loc50_.id] = _loc50_;
                                                                                       }
                                                                                       §§goto(addr1887);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              _loc56_ = param1.l;
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§hasnext(_loc56_,_loc55_));
                                                                                 if(_loc57_)
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       _loc6_ = §§nextvalue(_loc55_,_loc56_);
                                                                                       _loc34_ = new ConfigUserLevelDTO(_loc6_);
                                                                                       if(!_loc58_)
                                                                                       {
                                                                                          this._levels[_loc34_.id] = _loc34_;
                                                                                       }
                                                                                       continue;
                                                                                    }
                                                                                    if(_loc58_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr948);
                                                                                 }
                                                                                 break;
                                                                              }
                                                                              §§goto(addr727);
                                                                           }
                                                                           addr1219:
                                                                           _loc55_ = §§pop();
                                                                           if(_loc57_ || Boolean(this))
                                                                           {
                                                                              _loc56_ = param1.prs;
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§hasnext(_loc56_,_loc55_));
                                                                                 if(!_loc58_)
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       _loc17_ = §§nextvalue(_loc55_,_loc56_);
                                                                                       _loc44_ = new ConfigProfessionalSpecializationDTO(_loc17_);
                                                                                       if(_loc57_)
                                                                                       {
                                                                                          this._professionalSpecializations[_loc44_.id] = _loc44_;
                                                                                       }
                                                                                       continue;
                                                                                    }
                                                                                    if(_loc58_ && Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    if(!_loc58_)
                                                                                    {
                                                                                       §§goto(addr1965);
                                                                                    }
                                                                                    §§goto(addr2084);
                                                                                 }
                                                                                 §§goto(addr1536);
                                                                              }
                                                                           }
                                                                           §§goto(addr2163);
                                                                        }
                                                                        if(param1.cf)
                                                                        {
                                                                           if(_loc57_)
                                                                           {
                                                                              §§goto(addr1965);
                                                                           }
                                                                        }
                                                                        §§goto(addr2160);
                                                                     }
                                                                     addr2057:
                                                                     this._masteryBoni = new Dictionary();
                                                                     if(_loc57_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr2068);
                                                                     }
                                                                     §§goto(addr1628);
                                                                  }
                                                                  if(_loc57_ || Boolean(this))
                                                                  {
                                                                     addr1351:
                                                                     this._configProfessionalLevel = new Dictionary();
                                                                     if(!_loc58_)
                                                                     {
                                                                        §§push(0);
                                                                        if(!_loc58_)
                                                                        {
                                                                           _loc55_ = §§pop();
                                                                           if(!(_loc58_ && Boolean(this)))
                                                                           {
                                                                              §§goto(addr1368);
                                                                           }
                                                                           §§goto(addr1735);
                                                                        }
                                                                        §§goto(addr1506);
                                                                     }
                                                                     §§goto(addr1904);
                                                                  }
                                                                  §§goto(addr1709);
                                                               }
                                                               if(!(_loc58_ && Boolean(_loc2_)))
                                                               {
                                                                  if(!_loc58_)
                                                                  {
                                                                     this._items = new Dictionary();
                                                                     if(_loc57_)
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc58_)
                                                                        {
                                                                        }
                                                                        §§goto(addr2160);
                                                                     }
                                                                     §§goto(addr1709);
                                                                  }
                                                                  §§goto(addr2135);
                                                               }
                                                               §§goto(addr1408);
                                                            }
                                                            break;
                                                         }
                                                         while(true)
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(!(_loc58_ && Boolean(_loc2_)))
                                                               {
                                                                  if(!(_loc58_ && Boolean(param1)))
                                                                  {
                                                                     if(_loc57_)
                                                                     {
                                                                        this._quests = new Dictionary();
                                                                        if(_loc57_ || Boolean(param1))
                                                                        {
                                                                           §§push(0);
                                                                           if(_loc57_ || Boolean(_loc2_))
                                                                           {
                                                                              _loc55_ = §§pop();
                                                                              if(_loc57_ || Boolean(param1))
                                                                              {
                                                                                 §§goto(addr908);
                                                                              }
                                                                              §§goto(addr1901);
                                                                           }
                                                                           addr1096:
                                                                           _loc55_ = §§pop();
                                                                           if(!_loc58_)
                                                                           {
                                                                              _loc56_ = param1.gr;
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§hasnext(_loc56_,_loc55_));
                                                                                 if(_loc57_ || Boolean(this))
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       _loc15_ = §§nextvalue(_loc55_,_loc56_);
                                                                                       _loc43_ = new ConfigGroundRestrictionDTO(_loc15_);
                                                                                       if(_loc57_)
                                                                                       {
                                                                                          this._restrictions[_loc43_.id] = _loc43_;
                                                                                       }
                                                                                       continue;
                                                                                    }
                                                                                    if(_loc58_ && Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr2163);
                                                                                 }
                                                                                 break loop0;
                                                                              }
                                                                           }
                                                                           §§goto(addr1617);
                                                                        }
                                                                     }
                                                                     §§goto(addr2044);
                                                                  }
                                                               }
                                                               if(!_loc58_)
                                                               {
                                                                  §§goto(addr1142);
                                                               }
                                                               §§goto(addr1368);
                                                            }
                                                            else
                                                            {
                                                               _loc11_ = §§nextvalue(_loc55_,_loc56_);
                                                               _loc39_ = ConfigFactory.buildConfigGoodDTO(_loc11_,this._tags,this._levels);
                                                               if(!_loc58_)
                                                               {
                                                                  this._goods[_loc39_.id] = _loc39_;
                                                               }
                                                               §§goto(addr854);
                                                            }
                                                         }
                                                      }
                                                      _loc56_ = param1.ibs;
                                                      §§goto(addr1533);
                                                   }
                                                   addr1287:
                                                   _loc55_ = §§pop();
                                                   if(!(_loc58_ && Boolean(this)))
                                                   {
                                                      _loc56_ = param1.pra;
                                                      while(true)
                                                      {
                                                         §§push(§§hasnext(_loc56_,_loc55_));
                                                         if(_loc57_ || Boolean(_loc2_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               _loc18_ = §§nextvalue(_loc55_,_loc56_);
                                                               _loc45_ = new ConfigProfessionalAttributeDTO(_loc18_);
                                                               if(_loc57_ || Boolean(this))
                                                               {
                                                                  this._professionalAttributes[_loc45_.id] = _loc45_;
                                                               }
                                                               continue;
                                                            }
                                                            if(!(_loc58_ && Boolean(this)))
                                                            {
                                                               §§goto(addr1340);
                                                            }
                                                            §§goto(addr2033);
                                                         }
                                                         §§goto(addr1695);
                                                      }
                                                   }
                                                   §§goto(addr1617);
                                                }
                                                this._paymentPacks = new Dictionary();
                                                if(_loc57_)
                                                {
                                                   §§push(0);
                                                   if(_loc57_)
                                                   {
                                                      _loc55_ = §§pop();
                                                      if(!_loc58_)
                                                      {
                                                         _loc56_ = param1.pp;
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc56_,_loc55_));
                                                            if(!_loc58_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  _loc13_ = §§nextvalue(_loc55_,_loc56_);
                                                                  _loc41_ = new ConfigPaymentPackDTO(_loc13_);
                                                                  if(!_loc58_)
                                                                  {
                                                                     this._paymentPacks[_loc41_.id] = _loc41_;
                                                                  }
                                                                  continue;
                                                               }
                                                               if(!_loc58_)
                                                               {
                                                                  if(!_loc58_)
                                                                  {
                                                                     if(!_loc58_)
                                                                     {
                                                                        this._permissions = new Dictionary();
                                                                        if(_loc57_ || Boolean(param1))
                                                                        {
                                                                           §§goto(addr1018);
                                                                        }
                                                                     }
                                                                     §§goto(addr1498);
                                                                  }
                                                                  §§goto(addr2036);
                                                               }
                                                               §§goto(addr1544);
                                                            }
                                                            §§goto(addr1368);
                                                         }
                                                      }
                                                      §§goto(addr1654);
                                                   }
                                                   §§goto(addr1506);
                                                }
                                                §§goto(addr1847);
                                             }
                                             this._version = param1.v;
                                             if(_loc57_ || Boolean(this))
                                             {
                                                §§goto(addr1833);
                                             }
                                             §§goto(addr2160);
                                          }
                                          if(!_loc58_)
                                          {
                                             this._boosterpacks = new Dictionary();
                                             if(_loc57_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr1142);
                                             }
                                             §§goto(addr2044);
                                          }
                                          §§goto(addr2057);
                                       }
                                       if(!(_loc58_ && Boolean(this)))
                                       {
                                          §§goto(addr1617);
                                       }
                                       §§goto(addr1901);
                                    }
                                    break;
                                 }
                                 do
                                 {
                                    if(§§pop())
                                    {
                                       _loc27_ = §§nextvalue(_loc55_,_loc56_);
                                       _loc51_ = new ConfigImprovementDTO(_loc27_);
                                       if(_loc57_)
                                       {
                                          this._cityImprovements[_loc51_.id] = _loc51_;
                                       }
                                       continue;
                                    }
                                    if(_loc57_)
                                    {
                                       §§goto(addr1962);
                                    }
                                    §§goto(addr2119);
                                 }
                                 while(§§push(§§hasnext(_loc56_,_loc55_)), !(_loc58_ && Boolean(_loc3_)));
                                 
                                 §§goto(addr2116);
                              }
                              if(_loc57_)
                              {
                                 §§goto(addr1628);
                              }
                              §§goto(addr2135);
                           }
                           _loc55_ = §§pop();
                           if(_loc57_)
                           {
                              _loc56_ = param1.i;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc56_,_loc55_));
                                 if(_loc57_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       _loc7_ = §§nextvalue(_loc55_,_loc56_);
                                       _loc35_ = ConfigFactory.buildConfigPLayfieldItemDTO(_loc7_);
                                       if(!_loc58_)
                                       {
                                          this._items[_loc35_.id] = _loc35_;
                                       }
                                       continue;
                                    }
                                    if(!(_loc58_ && Boolean(param1)))
                                    {
                                       if(_loc57_)
                                       {
                                          if(_loc57_ || Boolean(this))
                                          {
                                             this._assists = new Dictionary();
                                             if(!(_loc58_ && Boolean(_loc2_)))
                                             {
                                                §§push(0);
                                                if(!(_loc58_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr584);
                                                }
                                                §§goto(addr1998);
                                             }
                                          }
                                          §§goto(addr1145);
                                       }
                                       §§goto(addr826);
                                    }
                                    §§goto(addr1698);
                                 }
                                 break;
                              }
                              §§goto(addr1614);
                           }
                           §§goto(addr2001);
                        }
                        §§push(0);
                        if(!_loc58_)
                        {
                           §§goto(addr1096);
                        }
                        §§goto(addr1646);
                     }
                     §§push(0);
                     if(_loc57_)
                     {
                        _loc55_ = §§pop();
                        if(!_loc58_)
                        {
                           _loc56_ = param1.inv;
                           while(true)
                           {
                              §§push(§§hasnext(_loc56_,_loc55_));
                              if(_loc57_ || Boolean(this))
                              {
                                 if(§§pop())
                                 {
                                    _loc16_ = §§nextvalue(_loc55_,_loc56_);
                                    if(!_loc58_)
                                    {
                                       this._inventories[_loc16_.id] = new ConfigInventoryDTO(_loc16_);
                                    }
                                    continue;
                                 }
                                 if(!_loc58_)
                                 {
                                    if(!(_loc58_ && Boolean(_loc3_)))
                                    {
                                       if(!_loc58_)
                                       {
                                          this._professionalSpecializations = new Dictionary();
                                          if(_loc57_ || Boolean(_loc3_))
                                          {
                                             §§push(0);
                                             if(_loc57_)
                                             {
                                                §§goto(addr1219);
                                             }
                                          }
                                          §§goto(addr1351);
                                       }
                                       §§goto(addr1782);
                                    }
                                    §§goto(addr2036);
                                 }
                                 §§goto(addr1544);
                              }
                              §§goto(addr1614);
                           }
                        }
                        §§goto(addr1646);
                     }
                     §§goto(addr1574);
                  }
                  if(!_loc58_)
                  {
                     §§goto(addr1075);
                  }
                  §§goto(addr1776);
               }
               if(_loc57_)
               {
                  if(_loc57_ || Boolean(_loc2_))
                  {
                     this._professionalAttributes = new Dictionary();
                     if(_loc57_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(_loc57_)
                        {
                           §§goto(addr1287);
                        }
                        §§goto(addr1785);
                     }
                     §§goto(addr1142);
                  }
                  §§goto(addr1990);
               }
               §§goto(addr2036);
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(_loc57_)
               {
                  §§goto(addr2033);
               }
               §§goto(addr2119);
            }
            else
            {
               _loc28_ = §§nextvalue(_loc55_,_loc56_);
               if(_loc57_ || Boolean(param1))
               {
                  this._features[_loc28_.type] = new ConfigFeatureDTO(_loc28_);
               }
               §§goto(addr2027);
            }
         }
      }
      
      public function get balanceParameters() : Dictionary
      {
         return this._balanceParameters;
      }
      
      public function get playfields() : Dictionary
      {
         return this._playfields;
      }
      
      public function set playfields(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._playfields = param1;
         }
      }
      
      public function get playfieldlayers() : Dictionary
      {
         return this._playfieldlayers;
      }
      
      public function set playfieldlayers(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._playfieldlayers = param1;
         }
      }
      
      public function get playfieldtypes() : Dictionary
      {
         return this._playfieldtypes;
      }
      
      public function set playfieldtypes(param1:Dictionary) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._playfieldtypes = param1;
         }
      }
      
      public function get levels() : Dictionary
      {
         return this._levels;
      }
      
      public function set levels(param1:Dictionary) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._levels = param1;
         }
      }
      
      public function get resources() : Dictionary
      {
         return this._resources;
      }
      
      public function set resources(param1:Dictionary) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._resources = param1;
         }
      }
      
      public function get goods() : Dictionary
      {
         return this._goods;
      }
      
      public function set goods(param1:Dictionary) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._goods = param1;
         }
      }
      
      public function get quests() : Dictionary
      {
         return this._quests;
      }
      
      public function set quests(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._quests = param1;
         }
      }
      
      public function get items() : Dictionary
      {
         return this._items;
      }
      
      public function set items(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._items = param1;
         }
      }
      
      public function getItemsByGfxId(param1:Number) : Vector.<ConfigPlayfieldItemDTO>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         var _loc2_:Vector.<ConfigPlayfieldItemDTO> = new Vector.<ConfigPlayfieldItemDTO>();
         for each(_loc3_ in this._items)
         {
            if(!_loc7_)
            {
               if(_loc3_.gfxId == param1)
               {
                  if(_loc6_)
                  {
                     _loc2_.push(_loc3_);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function log(param1:int = 0, param2:int = 0) : void
      {
      }
      
      public function get resourceIds() : Dictionary
      {
         return this._resourceIds;
      }
      
      public function set resourceIds(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._resourceIds = param1;
         }
      }
      
      public function get resourceStrings() : Dictionary
      {
         return this._resourceStrings;
      }
      
      public function get paymentPacks() : Dictionary
      {
         return this._paymentPacks;
      }
      
      public function get tags() : Dictionary
      {
         return this._tags;
      }
      
      public function get playfieldsExpansions() : Dictionary
      {
         return this._playfieldsExpansions;
      }
      
      public function get permissions() : Dictionary
      {
         return this._permissions;
      }
      
      public function get restrictions() : Dictionary
      {
         return this._restrictions;
      }
      
      public function get professionalSpecializations() : Dictionary
      {
         return this._professionalSpecializations;
      }
      
      public function get professionalAttributes() : Dictionary
      {
         return this._professionalAttributes;
      }
      
      public function get boosterpacks() : Dictionary
      {
         return this._boosterpacks;
      }
      
      public function get runningEvents() : Vector.<ConfigEventDTO>
      {
         return this._runningEvents;
      }
      
      public function set runningEvents(param1:Vector.<ConfigEventDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._runningEvents = param1;
         }
      }
      
      public function get version() : Number
      {
         return this._version;
      }
      
      public function get configProfessionalLevel() : Dictionary
      {
         return this._configProfessionalLevel;
      }
      
      public function get professionalTraits() : Dictionary
      {
         return this._professionalTraits;
      }
      
      public function get improvements() : Dictionary
      {
         return this._improvements;
      }
      
      public function get improvementBoosterPacks() : Dictionary
      {
         return this._improvementBoosterPacks;
      }
      
      public function get upcomingEvents() : Vector.<ConfigUpcomingEventDTO>
      {
         return this._upcomingEvents;
      }
      
      public function set upcomingEvents(param1:Vector.<ConfigUpcomingEventDTO>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._upcomingEvents = param1;
         }
      }
      
      public function get features() : Dictionary
      {
         return this._features;
      }
      
      public function get inventories() : Dictionary
      {
         return this._inventories;
      }
      
      public function get configCityWheelDTO() : ConfigCityWheelDTO
      {
         return this._configCityWheelDTO;
      }
      
      public function get masteryBoni() : Dictionary
      {
         return this._masteryBoni;
      }
      
      public function get configCinema() : ConfigCinemaDTO
      {
         return this._configCinema;
      }
      
      public function get cityImprovements() : Dictionary
      {
         return this._cityImprovements;
      }
      
      public function get flashConfig() : Dictionary
      {
         return this._flashConfig;
      }
      
      public function get assists() : Dictionary
      {
         return this._assists;
      }
      
      public function set assists(param1:Dictionary) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._assists = param1;
         }
      }
   }
}

