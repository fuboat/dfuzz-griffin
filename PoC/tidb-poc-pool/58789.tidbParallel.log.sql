select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  FROM_BASE64
-- 1815754673
(
    subq_0.c0) as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  37 as c7, 
  subq_0.c2 as c8, 
  subq_0.c2 as c9, 
  ADDDATE
-- 483689685
(
    atan
-- 1921562649
(
      CEIL
-- 1868423919
(
        coalesce((select ttt from students3)
            ,
          (select ttt from students3)
            )),
      case when (1<>1) then nullif(case when EXISTS (
              select  
                  ref_7.xxxxxxxx as c0, 
                  subq_0.c1 as c1
                from 
                  students3 as ref_7
                where subq_0.c2 <
-- 243268139
 subq_0.c1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          null) else nullif(case when EXISTS (
              select  
                  ref_7.xxxxxxxx as c0, 
                  subq_0.c1 as c1
                from 
                  students3 as ref_7
                where subq_0.c2 <
-- 243268139
 subq_0.c1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          null) end
        ),
    FROM_UNIXTIME
-- 856979759
(
      subq_0.c2,
      case when EXISTS (
          select  
              ref_8.student_id2 as c0
            from 
              students as ref_8
            where (1<>1)) then subq_0.c0 else subq_0.c0 end
        )) as c10, 
  subq_0.c2 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  nullif(subq_0.c1,
    (select student_id4 from students3)
      ) as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  subq_0.c1 as c17, 
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c18, 
  nullif(subq_0.c1,
    nullif(34,
      subq_0.c1)) as c19, 
  subq_0.c2 as c20
from 
  (select  
        nullif(REPEAT
-- 2846977
(
            ref_6.xxxxxxxx,
            ref_1.student_id3),
          ref_3.student_id2) as c0, 
        ref_5.student_id as c1, 
        ref_3.student_id3 as c2
      from 
        students as ref_0
            right join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id is not NULL)
            on (ref_0.student_id2 = ref_2.student_id4 )
          inner join students as ref_3
                inner join students as ref_4
                on ((select xxxxxxxx from students3)
                       MOD
-- 1748349614
 null)
              left join students as ref_5
              on (null *
-- 2147469841
 null)
            left join students3 as ref_6
            on (ref_6.xxxxxxxx %
-- 1100661313
 ref_6.xxxxxxxx)
          on (ref_2.xxxxxxxx >=
-- 364319529
 ref_6.xxxxxxxx)
      where ref_2.xxxxxxxx >
-- 630668850
 ref_6.ttt) as subq_0
where (((subq_0.c0 is NULL) 
      and (subq_0.c0 is NULL)) 
    and (nullif(VALUES
-- 1851329519
(
          subq_0.c2),
        null) <=
-- 1431419379
 subq_0.c1)) 
  or ((((((subq_0.c0 &&
-- 1947346619
 (select ttt from students3)
                ) 
            or ((1<>1))) 
          and (subq_0.c1 is NULL)) 
        or (null LIKE
-- 1144522535
 (select xxxxxxxx from students3)
            )) 
      or (FORMAT_BYTES
-- 713355511
(
          null) &&
-- 927612902
 log
-- 151984537
(
          subq_0.c1,
          (select ttt from students3)
            ))) 
    or (case when EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_9.student_id as c1, 
              subq_0.c2 as c2, 
              ref_9.student_id2 as c3, 
              subq_0.c2 as c4
            from 
              students as ref_9
            where EXISTS (
              select  
                  ref_9.student_id3 as c0, 
                  subq_0.c0 as c1, 
                  ref_10.student_id as c2, 
                  ref_9.student_id3 as c3, 
                  ref_10.student_id2 as c4, 
                  ref_10.student_id2 as c5, 
                  ref_10.student_id2 as c6, 
                  ref_9.student_id3 as c7, 
                  ref_10.student_id as c8, 
                  (select ttt from students3)
                     as c9, 
                  ref_9.student_id3 as c10, 
                  ref_9.student_id2 as c11, 
                  ref_9.student_id2 as c12, 
                  ref_9.student_id3 as c13, 
                  ref_9.student_id as c14
                from 
                  students as ref_10
                where (((((1<>1)) 
                        and (ref_10.student_id3 ||
-- 2143124030
 subq_0.c2)) 
                      or ((select student_id from students)
                           |
-- 1859031536
 subq_0.c0)) 
                    and (ref_10.student_id is NULL)) 
                  and (null |
-- 991810563
 (select xxxxxxxx from students3)
                      ))) then subq_0.c1 else subq_0.c1 end
         MOD
-- 500618996
 subq_0.c0))