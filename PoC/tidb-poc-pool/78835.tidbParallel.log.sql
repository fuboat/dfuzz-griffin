select  
  ref_0.student_id4 as c0, 
  nullif(subq_0.c0,
    subq_1.c1) as c1, 
  case when subq_1.c0 |
-- 1660641217
 subq_1.c3 then 37 else 37 end
     as c2, 
  case when ref_0.xxxxxxxx MOD
-- 1146162141
 ref_0.xxxxxxxx then subq_1.c0 else subq_1.c0 end
     as c3, 
  ref_0.student_id4 as c4, 
  subq_1.c1 as c5, 
  ref_0.xxxxxxxx as c6, 
  case when EXISTS (
      select  
          subq_1.c0 as c0, 
          subq_1.c1 as c1, 
          ref_4.xxxxxxxx as c2, 
          subq_0.c0 as c3, 
          (select student_id from students)
             as c4, 
          subq_0.c0 as c5
        from 
          students3 as ref_4
            inner join students as ref_5
            on (((1=1)) 
                or (EXISTS (
                  select  
                      (select ttt from students3)
                         as c0, 
                      subq_0.c0 as c1
                    from 
                      students3 as ref_6
                    where null /
-- 1134550627
 ref_6.ttt)))
        where ((ref_4.xxxxxxxx is not NULL) 
            or (ref_5.student_id3 XOR
-- 1292072293
 ref_0.xxxxxxxx)) 
          and ((subq_1.c0 <
-- 941353885
 subq_1.c0) 
            and (ref_0.xxxxxxxx /
-- 1372914363
 ref_4.ttt))) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c7, 
  case when subq_1.c1 |
-- 2144072703
 case when subq_1.c5 >
-- 1503075218
 (select xxxxxxxx from students3)
             then subq_1.c0 else subq_1.c0 end
         then subq_1.c2 else subq_1.c2 end
     as c8, 
  case when ref_0.ttt MOD
-- 494106348
 ref_0.ttt then nullif(ref_0.ttt,
      subq_1.c2) else nullif(ref_0.ttt,
      subq_1.c2) end
     as c9
from 
  students3 as ref_0
    right join (select  
            (select student_id3 from students)
               as c0
          from 
            students3 as ref_1
          where (EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_2.ttt as c1, 
                  (select student_id4 from students3)
                     as c2, 
                  ref_2.xxxxxxxx as c3, 
                  ref_2.student_id4 as c4, 
                  69 as c5, 
                  ref_1.ttt as c6, 
                  ref_2.xxxxxxxx as c7, 
                  ref_2.xxxxxxxx as c8, 
                  ref_1.ttt as c9, 
                  ref_2.xxxxxxxx as c10, 
                  ref_1.xxxxxxxx as c11, 
                  ref_1.ttt as c12, 
                  ref_2.student_id4 as c13, 
                  ref_1.student_id4 as c14, 
                  ref_1.ttt as c15, 
                  ref_2.xxxxxxxx as c16, 
                  ref_2.student_id4 as c17
                from 
                  students3 as ref_2
                where ref_1.xxxxxxxx %
-- 84938416
 ref_2.student_id4)) 
            and (ref_1.ttt OR
-- 815859315
 ref_1.ttt)) as subq_0
      left join (select  
            (select student_id3 from students)
               as c0, 
            ref_3.student_id4 as c1, 
            ref_3.ttt as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_3.ttt as c4, 
            ref_3.ttt as c5
          from 
            students3 as ref_3
          where (ref_3.ttt ^
-- 41733544
 ref_3.xxxxxxxx) 
            and (ref_3.xxxxxxxx >
-- 1832237385
 ref_3.ttt)) as subq_1
      on (subq_1.c3 &&
-- 1046091840
 subq_1.c2)
    on (subq_0.c0 <
-- 941353885
 subq_1.c0)
where ref_0.student_id4 %
-- 1639672320
 VALUES
-- 1897061151
(
    subq_1.c0)