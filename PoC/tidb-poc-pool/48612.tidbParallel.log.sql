select  
  ref_4.xxxxxxxx as c0, 
  ref_6.student_id as c1, 
  ref_0.student_id4 as c2, 
  subq_0.c5 as c3, 
  subq_0.c0 as c4, 
  case when CHAR
-- 379366797
(
        subq_0.c4,
        ref_6.student_id3) LIKE
-- 1380171692
 ref_4.ttt then ref_6.student_id else ref_6.student_id end
     as c5, 
  ref_4.xxxxxxxx as c6, 
  nullif(ref_0.xxxxxxxx,
    case when (ref_0.xxxxxxxx is NULL) 
        and (EXISTS (
          select  
              ref_1.student_id4 as c0, 
              ref_1.student_id4 as c1, 
              subq_1.c7 as c2, 
              ref_0.ttt as c3, 
              ref_5.ttt as c4, 
              ref_4.student_id4 as c5, 
              ref_13.student_id2 as c6, 
              ref_0.student_id4 as c7
            from 
              students as ref_13
            where subq_1.c5 &&
-- 270744729
 subq_1.c5)) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
      ) as c7, 
  ref_2.student_id3 as c8, 
  ref_1.student_id4 as c9, 
  ref_2.student_id2 as c10, 
  ref_1.student_id4 as c11, 
  ref_4.student_id4 as c12, 
  ref_4.student_id4 as c13, 
  ref_5.student_id4 as c14, 
  case when case when ref_0.ttt &
-- 1141616124
 ref_1.ttt then 47 else 47 end
         MOD
-- 1175526309
 subq_1.c5 then nullif(subq_0.c6,
      ref_2.student_id2) else nullif(subq_0.c6,
      ref_2.student_id2) end
     as c15, 
  ref_4.student_id4 as c16, 
  ref_3.xxxxxxxx as c17, 
  ref_5.ttt as c18, 
  json_object
-- 1896595622
(
    ref_4.xxxxxxxx,
    subq_1.c1) as c19, 
  ref_2.student_id2 as c20, 
  ref_1.xxxxxxxx as c21, 
  ref_1.student_id4 as c22, 
  subq_1.c5 as c23
from 
  students3 as ref_0
    left join students3 as ref_1
            left join students as ref_2
              right join students3 as ref_3
              on (ref_2.student_id2 <
-- 1820388464
 (select xxxxxxxx from students3)
                    )
            on ((ref_1.xxxxxxxx !=
-- 1726956429
 ref_3.ttt) 
                and ((null MOD
-- 1433102829
 ref_1.ttt) 
                  and (ref_3.ttt LIKE
-- 1498617647
 ref_3.student_id4)))
          left join students3 as ref_4
          on (ref_2.student_id <>
-- 1953443376
 ref_3.xxxxxxxx)
        left join students3 as ref_5
        on ((select xxxxxxxx from students3)
               <
-- 1285228804
 ref_3.ttt)
      left join students as ref_6
          right join (select  
                ref_7.student_id3 as c0, 
                ref_7.student_id2 as c1, 
                (select student_id from students)
                   as c2, 
                ref_7.student_id as c3, 
                ref_7.student_id2 as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_7.student_id3 as c7
              from 
                students as ref_7
              where (select xxxxxxxx from students3)
                   |
-- 2033505236
 (select xxxxxxxx from students3)
                  ) as subq_0
          on ((select xxxxxxxx from students3)
                 &&
-- 524872353
 subq_0.c5)
        inner join (select  
              ref_8.student_id3 as c0, 
              ref_8.student_id as c1, 
              ref_8.student_id2 as c2, 
              ref_8.student_id2 as c3, 
              ref_8.student_id as c4, 
              ref_9.student_id2 as c5, 
              ref_9.student_id2 as c6, 
              ref_8.student_id2 as c7
            from 
              students as ref_8
                inner join students as ref_9
                on (null ||
-- 703550253
 ref_9.student_id3)
            where ((1<>1)) 
              or ((1<>1))) as subq_1
        on (ref_6.student_id3 = subq_1.c0 )
      on (ref_2.student_id3 = ref_6.student_id )
    on (EXISTS (
        select  
            ref_6.student_id2 as c0, 
            subq_0.c7 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_3.ttt as c3, 
            ref_0.student_id4 as c4, 
            ref_4.student_id4 as c5, 
            ref_10.student_id3 as c6, 
            ref_10.student_id2 as c7, 
            ref_0.ttt as c8, 
            ref_1.ttt as c9, 
            ref_0.xxxxxxxx as c10
          from 
            students as ref_10
          where (((1<>1)) 
              and (((ref_1.ttt OR
-- 1708302647
 ref_0.xxxxxxxx) 
                  or (((1<>1)) 
                    and (EXISTS (
                      select  
                          ref_11.student_id2 as c0, 
                          ref_6.student_id as c1, 
                          ref_11.student_id2 as c2, 
                          ref_1.xxxxxxxx as c3, 
                          subq_0.c3 as c4
                        from 
                          students as ref_11
                        where (ref_5.ttt &
-- 1585990364
 ref_1.xxxxxxxx) 
                          and ((ref_5.ttt ||
-- 845563291
 (select xxxxxxxx from students3)
                                ) 
                            and ((select student_id4 from students3)
                                 is NULL)))))) 
                or (EXISTS (
                  select  
                      (select ttt from students3)
                         as c0
                    from 
                      students as ref_12
                    where ref_2.student_id2 <=
-- 1884167637
 ref_0.xxxxxxxx)))) 
            and ((select xxxxxxxx from students3)
                 =
-- 2006811972
 ref_4.xxxxxxxx)))
where VALUES
-- 6555366
(
    ref_3.xxxxxxxx) <
-- 1285228804
 ref_1.ttt