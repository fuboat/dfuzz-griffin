WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    ref_4.student_id as c1, 
    case when (1=1) then ref_0.student_id else ref_0.student_id end
       as c2, 
    subq_0.c1 as c3, 
    concat_ws
-- 759316586
(
      ref_0.student_id2,
      ref_3.xxxxxxxx) as c4, 
    ref_1.student_id4 as c5, 
    ref_0.student_id2 as c6, 
    95 as c7
  from 
    students as ref_0
      right join students3 as ref_1
          inner join (select  
                ref_2.student_id4 as c0, 
                ref_2.student_id4 as c1
              from 
                students3 as ref_2
              where ref_2.ttt MOD
-- 410409117
 ref_2.student_id4) as subq_0
          on ((1<>1))
        inner join students3 as ref_3
          right join students as ref_4
          on (ref_3.student_id4 = ref_4.student_id )
        on (ref_3.xxxxxxxx ||
-- 1615935710
 ref_1.ttt)
      on (ref_4.student_id3 &&
-- 1610120709
 ref_1.xxxxxxxx)
  where ref_1.ttt *
-- 378409503
 case when (select xxxxxxxx from students3)
           |
-- 1319041805
 ref_0.student_id then VALUES
-- 2070199088
(
        ref_1.xxxxxxxx) else VALUES
-- 2070199088
(
        ref_1.xxxxxxxx) end
      )
select  
    ref_11.c7 as c0, 
    ref_9.student_id as c1, 
    coalesce(subq_1.c7,
      subq_1.c7) as c2, 
    ref_5.student_id2 as c3, 
    ref_8.student_id4 as c4, 
    ref_6.student_id2 as c5, 
    subq_1.c3 as c6, 
    nullif(ref_11.c5,
      case when ref_6.student_id AND
-- 332266748
 ref_17.xxxxxxxx then case when ref_10.student_id3 is not NULL then ref_10.student_id else ref_10.student_id end
           else case when ref_10.student_id3 is not NULL then ref_10.student_id else ref_10.student_id end
           end
        ) as c7, 
    case when (subq_1.c2 !=
-- 336465782
 ref_8.ttt) 
        and ((ref_6.student_id XOR
-- 716334471
 ref_17.student_id4) 
          and ((EXISTS (
              select  
                  subq_1.c1 as c0, 
                  80 as c1, 
                  ref_7.student_id3 as c2, 
                  (select ttt from students3)
                     as c3
                from 
                  jennifer_0 as ref_18
                where subq_1.c8 ^
-- 1336092622
 subq_1.c6)) 
            and (ref_7.student_id ||
-- 733327814
 ref_11.c0))) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c8, 
    ref_11.c4 as c9, 
    ref_5.student_id2 as c10, 
    ref_11.c3 as c11, 
    ref_16.student_id2 as c12, 
    ref_13.c5 as c13, 
    ref_7.student_id2 as c14
  from 
    students as ref_5
              right join students as ref_6
              on ((((select ttt from students3)
                         <
-- 706043324
 null) 
                    or ((select ttt from students3)
                         ||
-- 1215828993
 null)) 
                  or ((select student_id4 from students3)
                       <
-- 740759355
 null))
            inner join students as ref_7
            on (null >=
-- 110613202
 null)
          left join students3 as ref_8
              inner join students as ref_9
                inner join students as ref_10
                on (ref_10.student_id3 MOD
-- 1276673168
 null)
              on (ref_9.student_id3 is NULL)
            left join jennifer_0 as ref_11
              left join jennifer_0 as ref_12
              on ((1<>1))
            on (ref_8.ttt !=
-- 1957747793
 ref_12.c1)
          on (ref_8.ttt ||
-- 1747844822
 ref_6.student_id2)
        left join jennifer_0 as ref_13
        on ((ref_8.xxxxxxxx %
-- 511702305
 ref_8.ttt) 
            and ((1=1)))
      right join students as ref_14
        inner join (select  
                ref_15.xxxxxxxx as c0, 
                ref_15.student_id4 as c1, 
                ref_15.xxxxxxxx as c2, 
                ref_15.xxxxxxxx as c3, 
                ref_15.ttt as c4, 
                ref_15.student_id4 as c5, 
                ref_15.ttt as c6, 
                ref_15.ttt as c7, 
                ref_15.ttt as c8
              from 
                students3 as ref_15
              where ref_15.ttt /
-- 771151432
 ref_15.ttt) as subq_1
          right join students as ref_16
            inner join students3 as ref_17
            on (null >
-- 1566288819
 ref_17.xxxxxxxx)
          on (ref_17.xxxxxxxx %
-- 511702305
 subq_1.c8)
        on ((subq_1.c8 <=
-- 745425661
 subq_1.c7) 
            and (subq_1.c8 ||
-- 76593093
 ref_17.xxxxxxxx))
      on ((subq_1.c0 <>
-- 1469262009
 ref_11.c0) 
          and (ref_6.student_id2 is not NULL))
  where (((1=1)) 
      and (ref_8.xxxxxxxx !=
-- 1315634022
 subq_1.c2)) 
    and ((EXISTS (
        select  
            ref_16.student_id2 as c0, 
            ref_11.c4 as c1, 
            subq_1.c0 as c2, 
            ref_17.xxxxxxxx as c3, 
            ref_7.student_id3 as c4
          from 
            students as ref_19
              left join students as ref_20
              on (((((((ref_8.xxxxxxxx %
-- 572660336
 ref_11.c5) 
                            and ((ref_13.c0 !=
-- 783368690
 subq_1.c7) 
                              or (ref_17.ttt <=
-- 745425661
 ref_8.ttt))) 
                          or ((1<>1))) 
                        or (ref_17.ttt <
-- 480298490
 ref_16.student_id2)) 
                      and (ref_8.xxxxxxxx %
-- 511702305
 ref_17.ttt)) 
                    and (ref_17.ttt >
-- 1111783898
 subq_1.c6)) 
                  or ((ref_8.ttt <>
-- 1973387981
 subq_1.c7) 
                    or (ref_17.xxxxxxxx %
-- 1100661313
 ref_17.xxxxxxxx)))
          where ref_10.student_id2 >=
-- 653448036
 subq_1.c8)) 
      or (ref_8.student_id4 &&
-- 1610120709
 subq_1.c2))
