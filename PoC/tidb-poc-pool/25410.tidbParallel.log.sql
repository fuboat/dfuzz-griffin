select  
  case when EXISTS (
      select  
          ref_2.xxxxxxxx as c0, 
          ref_11.xxxxxxxx as c1, 
          ref_2.ttt as c2, 
          case when subq_0.c6 XOR
-- 1722900352
 ref_11.ttt then subq_2.c1 else subq_2.c1 end
             as c3
        from 
          (select  
                ref_9.student_id4 as c0, 
                ref_9.ttt as c1, 
                ref_4.ttt as c2, 
                ref_9.xxxxxxxx as c3, 
                subq_1.c1 as c4, 
                ref_12.student_id as c5, 
                ref_9.ttt as c6, 
                (select ttt from students3)
                   as c7
              from 
                students as ref_12
              where ref_12.student_id2 |
-- 1772020847
 (select xxxxxxxx from students3)
                  ) as subq_4
        where (ref_11.xxxxxxxx >=
-- 146092376
 null) 
          and (subq_2.c3 &
-- 201412843
 subq_0.c6)) then case when (ref_1.xxxxxxxx ^
-- 1819919772
 ref_11.ttt) 
        or (subq_2.c10 ||
-- 788415147
 ref_11.student_id4) then ref_4.student_id4 else ref_4.student_id4 end
       else case when (ref_1.xxxxxxxx ^
-- 1819919772
 ref_11.ttt) 
        or (subq_2.c10 ||
-- 788415147
 ref_11.student_id4) then ref_4.student_id4 else ref_4.student_id4 end
       end
     as c0, 
  50 as c1, 
  subq_0.c7 as c2, 
  ref_11.student_id4 as c3, 
  ref_3.xxxxxxxx as c4, 
  subq_2.c8 as c5, 
  ref_10.student_id as c6, 
  ref_4.xxxxxxxx as c7, 
  ref_10.student_id3 as c8, 
  subq_1.c0 as c9
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.xxxxxxxx as c4, 
            (select student_id from students)
               as c5, 
            ref_0.ttt as c6, 
            (select student_id4 from students3)
               as c7
          from 
            students3 as ref_0
          where ref_0.ttt ||
-- 227068632
 ref_0.xxxxxxxx) as subq_0
      right join students3 as ref_1
          left join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id4 LIKE
-- 2012422292
 ref_3.student_id4)
            inner join students3 as ref_4
            on ((ref_4.student_id4 <
-- 125499895
 ref_4.xxxxxxxx) 
                and (EXISTS (
                  select  
                      ref_2.xxxxxxxx as c0, 
                      ref_3.xxxxxxxx as c1, 
                      ref_4.ttt as c2, 
                      ref_4.ttt as c3, 
                      ref_4.xxxxxxxx as c4, 
                      ref_5.student_id2 as c5, 
                      ref_2.xxxxxxxx as c6, 
                      ref_5.student_id3 as c7, 
                      ref_4.xxxxxxxx as c8
                    from 
                      students as ref_5
                    where (1<>1))))
          on (ref_4.student_id4 <>
-- 1581908968
 ref_3.student_id4)
        inner join (select  
              ref_6.xxxxxxxx as c0, 
              ref_6.student_id4 as c1
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx >
-- 1556658347
 ref_6.xxxxxxxx) as subq_1
        on (ref_1.ttt is NULL)
      on (ref_3.ttt is NULL)
    right join (select  
            ref_7.student_id4 as c0, 
            ref_7.student_id4 as c1, 
            ref_7.student_id4 as c2, 
            ref_7.xxxxxxxx as c3, 
            ref_7.student_id4 as c4, 
            ref_7.xxxxxxxx as c5, 
            ref_7.ttt as c6, 
            ref_7.student_id4 as c7, 
            ref_7.student_id4 as c8, 
            ref_7.ttt as c9, 
            ref_7.ttt as c10, 
            ref_7.ttt as c11, 
            ref_7.xxxxxxxx as c12
          from 
            students3 as ref_7
          where ((1<>1)) 
            and (ref_7.ttt >=
-- 1654017501
 null)) as subq_2
      inner join (select  
              ref_8.ttt as c0, 
              ref_8.ttt as c1, 
              ref_8.xxxxxxxx as c2
            from 
              students3 as ref_8
            where (ref_8.ttt is not NULL) 
              or (ref_8.student_id4 &&
-- 1927647495
 ref_8.xxxxxxxx)) as subq_3
        inner join students3 as ref_9
            right join students as ref_10
            on ((1=1))
          left join students3 as ref_11
          on (ref_10.student_id3 is NULL)
        on ((subq_3.c2 <>
-- 417672071
 ref_10.student_id3) 
            and (subq_3.c0 is NULL))
      on ((100 !=
-- 990784207
 subq_3.c0) 
          and ((ref_9.ttt OR
-- 1336573917
 subq_2.c11) 
            or ((subq_2.c1 <
-- 2060563645
 ref_11.ttt) 
              or (subq_3.c2 is not NULL))))
    on (ref_2.student_id4 %
-- 1338620985
 ref_10.student_id3)
where VALUES
-- 191860517
(
    ref_1.xxxxxxxx) MOD
-- 1146162141
 subq_0.c6